From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix-prefetch-git: add iterative shallow clone, fix invalid refspec
Date: Tue, 24 Aug 2021 11:02:12 +0000
Message-ID: <135545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135545
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
avoid full clone in fetchgit

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Describe the bug
`nix-prefetch-git` fails to do a shallow clone, when the commit is not directly reachable

related:
[stackoverflow: How to shallow clone a specific commit with depth 1?](https://stackoverflow.com/questions/31278902/how-to-shallow-clone-a-specific-commit-with-depth-1)

### Reproduce the bug
```
$ /nix/store/*-nixos-$(nixos-version --json | jq -r .nixosVersion)/nixos/pkgs/build-support/fetchgit/nix-prefetch-git \
  --url https://git.torproject.org/tor.git --rev 62a500dd1d3ad012e12b7bf49fad912c9733107a
```
### Actual behavior

full clone = large and slow
```
Receiving objects: 100% (278793/278793), 62.76 MiB | 5.51 MiB/s, done.

real    0m47.457s
user    0m52.799s
sys     0m3.514s
```
### Expected behavior

iterative shallow clone = small and fast
```
fetch loop: depth 2: received 2137 objects = 7.80 MiB @ 5.58 MiB/s
fetch loop: depth 6: received 1166 objects = 292.95 KiB @ 3.85 MiB/s

real    0m7.307s
user    0m3.003s
sys     0m1.153s
```
= 7x smaller and 6x faster

or: shallow clone with correct refspec
```
Receiving objects: 100% (2133/2133), 7.80 MiB | 5.30 MiB/s, done.

real    0m3.511s
user    0m1.180s
sys     0m0.687s
```
= 7x smaller and 12x faster

### Details

when the commit is not directly reachable
this means:
1. there is no refspec (tag or branch) to reach the commit.
only the nearest tag can be found ("peeled tag", sample: `foo-1.2.3^{}`)
2. `git clone $url --branch $hash` fails,
cos the git server config has `uploadpack.allowReachableSHA1InWant = false`

example:

the expected tag is `tor-0.4.6.6`, but fetchgit requests `tor-0.4.6.5^{}`
```
fatal: invalid refspec '+refs/tags/tor-0.4.6.5^{}'
```
"fetch by hash" fails
```
error: Server does not allow request for unadvertised object 62a500dd1d3ad012e12b7bf49fad912c9733107a
```
... so fetchgit does fallback to full-clone, which is wasteful

git fetch only works for refs
[fetchgit/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/default.nix#L25) says:

> NOTE:
>    fetchgit has one problem: git fetch only works for refs.
>    This is because fetching arbitrary (maybe dangling) commits may be a security risk
>    and checking whether a commit belongs to a ref is expensive. This may
>    change in the future when some caching is added to git (?)
>    Usually refs are either tags (refs/tags/\*) or branches (refs/heads/\*)
>    Cloning branches will make the hash check fail when there is an update.
>    But not all patches we want can be accessed by tags.
>    The workaround is getting the last n commits so that it's likely that they
>    still contain the hash we want.
>    for now : increase depth iteratively (TODO)

where does the invalid refspec `tor-0.4.6.5^{}` come from?
[fetchgit/nix-prefetch-git](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/nix-prefetch-git#L113) function `ref_from_hash` is trying to map the commit hash to a refspec (tag or branch)
```
$ cd ricochet-refresh/src/extern/tor
$ git ls-remote origin | grep -C1 62a500dd1d3ad012e12b7bf49fad912c9733107a

553177a8ee0c4a698ed05a49994dff7a7137a93e        refs/tags/tor-0.4.6.5
62a500dd1d3ad012e12b7bf49fad912c9733107a        refs/tags/tor-0.4.6.5^{}
3b9e8205ef57f6551b9449c23bb39f7ad63a1e18        refs/tags/tor-0.4.6.6
```
`refs/tags/tor-0.4.6.5^{}` is a "peeled tag" or "annotated tag".
this means, the commit `62a500d` comes AFTER the tag `tor-0.4.6.5` = commit `553177a`

now, fetchgit runs `git clone ... --branch '+refs/tags/tor-0.4.6.5^{}'`
which throws the error `fatal: invalid refspec '+refs/tags/tor-0.4.6.5^{}'`

fetchgit should clone the next tag, in this case `tor-0.4.6.6`,
and from there, seek back to the commit `62a500d`.
since the exact distance is unknown, we need "iterative shallow clone"

sample output
```
$ ./nix-prefetch-git --url https://git.torproject.org/tor.git --rev 62a500dd1d3ad012e12b7bf49fad912c9733107a
Initialized empty Git repository in /tmp/git-checkout-tmp-bQWK82co/tor-62a500d/.git/
error: Server does not allow request for unadvertised object 62a500dd1d3ad012e12b7bf49fad912c9733107a
fetch loop: depth 2: received 2137 objects = 7.80 MiB @ 5.15 MiB/s
fetch loop: depth 3: received nothing
fetch loop: depth 4: received nothing
fetch loop: depth 6: received 1166 objects = 292.95 KiB @ 4.96 MiB/s
fetch loop: depth 9: received nothing
fetch loop: done: found object 62a500dd1d3ad012e12b7bf49fad912c9733107a, type commit
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is 62a500dd1d3ad012e12b7bf49fad912c9733107a
path is /nix/store/44cgvmjr9jvziprv2jmin96c5xz39glm-tor-62a500d
git human-readable version is -- none --
Commit date is 2021-06-10 13:17:19 -0400
hash is 0nwm6h2y31d20h67vqc9hr44z3b359h3dsnifdijw5fcp1h3gwri
{
  "url": "https://git.torproject.org/tor.git",
  "rev": "62a500dd1d3ad012e12b7bf49fad912c9733107a",
  "date": "2021-06-10T13:17:19-04:00",
  "path": "/nix/store/44cgvmjr9jvziprv2jmin96c5xz39glm-tor-62a500d",
  "sha256": "0nwm6h2y31d20h67vqc9hr44z3b359h3dsnifdijw5fcp1h3gwri",
  "fetchSubmodules": false,
  "deepClone": false,
  "leaveDotGit": false
}
```
where does the invalid refspec `tor-0.4.6.5^{}` REALLY come from? (fixed)
`553177a` = tag `tor-0.4.6.5` pointing to commit `62a500d`
`62a500d` = commit of git submodule, in `git ls-remote` appears as "peeled tag" `refs/tags/tor-0.4.6.5^{}`

so the correct solution is

1. commit `62a500d` to peeled tag `refs/tags/tor-0.4.6.5^{}`
2. peeled tag to tag `refs/tags/tor-0.4.6.5` = commit `553177a`
3. clone by tag `refs/tags/tor-0.4.6.5`
4. `git rev-parse --short HEAD` should now be `62a500d`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135545
base-commit: 3cd570dfcd3f7be23e816f91dccee0d7637759cd
