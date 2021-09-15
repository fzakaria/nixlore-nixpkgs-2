From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix flake not working in git repository with LFS
Date: Wed, 15 Sep 2021 11:52:42 +0000
Message-ID: <137998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137998
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
My nix flake cannot be built. The git repository of the flake uses LFS. Error message:
```
❯ nix build ".#my-project"
Downloading cvode-2.5.0.tar.gz (1.8 MB)
Error downloading object: cvode-2.5.0.tar.gz (c6f0094): Smudge error: Error downloading cvode-2.5.0.tar.gz (c6f0094d907854488fd68efadce8c4890cc6ba518313bc26e13031838255f976): batch request: missing protocol: ""

Errors logged to /tmp/nix-133890-1/lfs/logs/20210915T123907.095919332.log
Use `git lfs logs last` to view the log.
error: external filter 'git-lfs filter-process' failed
fatal: cvode-2.5.0.tar.gz: smudge filter lfs failed
error: program 'git' failed with exit code 128
(use '--show-trace' to show detailed location information)
```
(here, `cvode-2.5.0.tar.gz` is a file already present & downloaded in the working directory)

Using `nix.package = pkgs.nixUnstable;` in `configuration.nix`, where `pkgs` is from `https://nixos.org/channels/nixos-21.05` on 2021-09-15. It *also* doesn't work if I try to pull the flake from remote: `nix build "git+ssh://git@gitlab.com…"` still fails with exactly the same error message.

Using `https://github.com/nixos/nixpkgs/archive/7cf9185aaeb95f79cfe9cae8689433434576aaff.tar.gz` (`release-21.05` from 2021-09-05) as `pkgs`, it works again.

### Steps To Reproduce
I don't have a minimal working example yet, sorry :/ (I first wanted to sketch out the issue, don't have much time available right now) I guess it will happen with many git lfs repositories?

### Expected behavior
Package should be built.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/p5lnl4zr45n7mf9kz9w8yz3rqh001b5c-bash-interactive-4.4-p23-dev
copying path '/nix/store/p5lnl4zr45n7mf9kz9w8yz3rqh001b5c-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.62, NixOS, 21.05.3065.b3083bc6933 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"emacs, nixos-21.05.3065.b3083bc6933, nixos-hardware, nixos-old-20.09.4393.068984c00e0, nixos-unstable-21.11pre314557.364b5555ee0, nixos-unstable-small-21.11pre314602.db88608d8c8, nixos-week-ago"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixUnstable
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137998
