From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sat, 19 Nov 2022 14:25:12 +0000
Message-ID: <201734.c1320896697@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#issuecomment-1320896697
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.python3Packages.angr
error: attribute 'overridePythonAttrs' missing

       at /home/artturin/nixgits/my-nixpkgs/pkgs/development/python-modules/angr/default.nix:34:14:

           33|   # Only the pinned release in setup.py works properly
           34|   unicorn' = unicorn.overridePythonAttrs (old: rec {
             |              ^
           35|     pname = "unicorn";
«derivation
```

i guess i should convert https://github.com/NixOS/nixpkgs/blob/3c5cc34fac30437567fb71882c19112fbde27bee/pkgs/development/interpreters/python/python-packages-base.nix#L17-L29 to overrideAttrs and passthru?
