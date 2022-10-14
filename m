From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.re: 1.9.0 -> 1.10.4
Date: Fri, 14 Oct 2022 08:49:00 +0000
Message-ID: <195928.rc995514384@nixpkgs.nixlore.dev>
In-Reply-To: <195928.rc995456632@nixpkgs.nixlore.dev>
References: <195928@nixpkgs.nixlore.dev> <195928.rc995456632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195928#discussion_r995514384
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/re/default.nix b/pkgs/development/ocaml-modules/re/default.nix
> @@ -2,15 +2,13 @@
> [...]
>  buildDunePackage rec {
>    pname = "re";
> -  version = "1.9.0";
> +  version = "1.10.4";
>  
> -  minimumOCamlVersion = "4.02";
> -
> -  useDune2 = lib.versionAtLeast ocaml.version "4.08";

Changed to `minimalOCamlVersion` which I think is the new/correct attr(?) and I also tried building on these version:
```
➜  nixpkgs git:(ulrikstrid--ocaml-re-1_10_4) ✗ nix build .#ocaml-ng.ocamlPackages_4_03.re
➜  nixpkgs git:(ulrikstrid--ocaml-re-1_10_4) ✗ nix build .#ocaml-ng.ocamlPackages_4_10.re
➜  nixpkgs git:(ulrikstrid--ocaml-re-1_10_4) ✗ nix build .#ocaml-ng.ocamlPackages_4_14.re
```
those 3 versions built fine so it doesn't break anything on my machine.
