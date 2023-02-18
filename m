From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot coerce null to string (M1 Mac)
Date: Sat, 18 Feb 2023 17:37:24 +0000
Message-ID: <217856.c1441946166@nixpkgs.nixlore.dev>
In-Reply-To: <217856@nixpkgs.nixlore.dev>
References: <217856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217856#issuecomment-1441946166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be reproduced on linux with:
``nix-build --expr 'with import ./. { system = "x86_64-openbsd"; }; stdenv'``

Edit:

The problem is in cc-native which seems to be rotted over time because we didn't add a new system for a longer time.

```
nix-repl> pkgs.stdenv.__bootPackages.stdenv.__bootPackages.cc.pname
"cc-native"

nix-repl> pkgs.stdenv.__bootPackages.stdenv.__bootPackages.cc.version
null
```

The problem is that cc-native has not version attr. Trying to find a fix for that right now.
