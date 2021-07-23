From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Crystal broken on darwin/macOS (not just 0.32.x)
Date: Fri, 23 Jul 2021 19:44:22 +0000
Message-ID: <131268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131268
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
From macOS/darwin I cannot build the `crystal` package.

### Steps To Reproduce
1. Get a Mac or find someone with a Mac :D
2. Ensure you are on the `nixpkgs-unstable` channel.
3. Execute `nix-shell -p crystal`.
4. Observe the package being broken.

Here's my output:
```sh
$ nix-shell -p crystal
error: Package ‘crystal-0.32.1’ in /nix/store/z18rhsp1qlh56kgrfjzv9k5ad1hy9brz-nixpkgs-21.11pre303315.16105403bdd/nixpkgs/pkgs/development/compilers/crystal/default.nix:212 is marked as broken, refusing to evaluate.

a) To temporarily allow broken packages, you can use an environment variable
   for a single invocation of the nix tools.

     $ export NIXPKGS_ALLOW_BROKEN=1

b) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

### Expected behavior
I expect `crystal` 1.0 to install. That it seems to be installing 0.32.1 is surprising to me.

### Additional context
I have looked around for current and prior issues regarding this, but didn't see any. My apologies if I've missed something obvious in my notes below. My Nix knowledge is still in its infancy.

[This line](https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/compilers/crystal/default.nix#L279) suggests to me that 1.0 is installed by default, but [this line](https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/compilers/crystal/default.nix#L218) seems to be what is being executed (0.32 being unable to install on macOS). [This comment](https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/compilers/crystal/default.nix#L28-L31) indicates some version chaining might be going on, but I might be grasping at straws.

My understanding is the `binary` attribute is sort of being derived in a chained fashion, but the derivation is configured such that the most recent version provides the overrides. So I wouldn't expect there to be any problems with this package since I have not indicated to install 0.32.x.

I have also tried `nix-shell -p crystal_1_0`. It provides the same messages re: 0.32.1.

Running the commands again with `NIXPKGS_ALLOW_BROKEN=1` does start a build, but again it tries to build 0.32.1. This ultimately fails with the same reason listed in the [derivation's comment for breaking 0.32.x](https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/compilers/crystal/default.nix#L217). Using `crystal_1_0` produces the same behavior.

### Notify maintainers
@david50407 @fabianhjr @manveru @peterhoeg 

@SuperSandro2000's [commit](https://github.com/NixOS/nixpkgs/commit/2ab8b31520fd5d2384e2a81b3bb358ffc1f7a747) has put in the relevant line, but I don't think this is the cause. Without it I'd still encounter a failure, just later.

### Metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/hsp7hzwkfqf5vx898a6xbqn0122axry2-DarwinTools-1
  /nix/store/j2n24ws0w3956cqq6c311ks42q22c75j-nix-info
copying path '/nix/store/hsp7hzwkfqf5vx898a6xbqn0122axry2-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/j2n24ws0w3956cqq6c311ks42q22c75j-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.4.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(logan): `"home-manager"`
 - channels(root): `"nixpkgs-21.11pre303315.16105403bdd, home-manager"`
 - nixpkgs: `/Users/logan/.nix-defexpr/channels/nixpkgs`
```

I'm taking best guess on the attributes.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: crystal shards oq
# a list of nixos modules affected by the problem
module:
```
### Appreciation

Thanks everyone for maintaining this project! Nix controls my entire local setup, and there's no going back to manual installs again :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131268
