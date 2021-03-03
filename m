From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Racket 8.0 CS: Can't build executables
Date: Wed, 03 Mar 2021 16:26:11 +0000
Message-ID: <114993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114993
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The new Racket 8.0 builds default to the Chez Scheme variant, which is fantastic. However, when I try to build an executable from a test file with `raco exe main.rkt`, it fails with the following error:
```
find-exe: can't find Racket executable for variant cs
  context...:
   /nix/store/yy5igx6zjwbc6gyj66mvq760xyhxzh9y-racket-8.0/share/racket/collects/compiler/embed.rkt:1445:0: create-embedding-executable
   /nix/store/yy5igx6zjwbc6gyj66mvq760xyhxzh9y-racket-8.0/share/racket/pkgs/compiler-lib/compiler/commands/exe.rkt:100:0
   body of "/nix/store/yy5igx6zjwbc6gyj66mvq760xyhxzh9y-racket-8.0/share/racket/pkgs/compiler-lib/compiler/commands/exe.rkt"
   /nix/store/yy5igx6zjwbc6gyj66mvq760xyhxzh9y-racket-8.0/share/racket/collects/raco/raco.rkt:41:0
   body of "/nix/store/yy5igx6zjwbc6gyj66mvq760xyhxzh9y-racket-8.0/share/racket/collects/raco/raco.rkt"
   body of "/nix/store/yy5igx6zjwbc6gyj66mvq760xyhxzh9y-racket-8.0/share/racket/collects/raco/main.rkt"
```

**To Reproduce**
Steps to reproduce the behavior:
1. `touch main.rkt`
2. `raco exe --cs main.rkt`

**Expected behavior**
Instead of throwing an error, it should produce an executable file called `main`.

**Additional context**
When I build an executable with `--3m` instead of `--cs`, it successfully builds an executable called `main`. I still get the linking issue as described in recent comments on #11698, which also badly needs fixing but I think can be worked around by using `makeWrapper`.

**Notify maintainers**
@henrytill @vrthra 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.18, NixOS, 20.09.20210227.d303eee (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `"nixos-20.09.3343.8d82c865b41, nixos-unstable-21.05pre273435.0aeba64fb26"`
 - channels(snead): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114993
