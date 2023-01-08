From: "abhillman" <abhillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell into default.nix: 'with import <nixpkgs> {};' ignored, but the same given on cmdline worked
Date: Sun, 08 Jan 2023 08:11:17 +0000
Message-ID: <172061.c1374752560@nixpkgs.nixlore.dev>
In-Reply-To: <172061@nixpkgs.nixlore.dev>
References: <172061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172061#issuecomment-1374752560
X-GitHub-Login: abhillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>If you are packaging an OCaml library (that will end up in pkgs/development/ocaml-modules), you should use pkgs.ocamlPackages.callPackage instead of pkgs.callPackage.

Amazing -- thank you so much. Works perfectly:
```bash
nix-shell -p 'with (import <nixpkgs> {}); pkgs.ocamlPackages.callPackage ./default.nix {}'
```
