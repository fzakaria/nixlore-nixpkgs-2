From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.ounit(2):_2.2.2_=E2=86=92_2.2.3?=
Date: Sun, 19 Jul 2020 11:42:11 +0000
Message-ID: <93016.rc456898099@nixpkgs.nixlore.dev>
In-Reply-To: <93016.rc456621725@nixpkgs.nixlore.dev>
References: <93016@nixpkgs.nixlore.dev> <93016.rc456621725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93016#discussion_r456898099
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ounit2/default.nix b/pkgs/development/ocaml-modules/ounit2/default.nix
> @@ -1,14 +1,14 @@
>  { lib, buildDunePackage, fetchurl, stdlib-shims }:
>  
>  buildDunePackage rec {
> -  minimumOCamlVersion = "4.02.3";
> +  minimumOCamlVersion = "4.04";

`nixpkgs-review` interestingly didn't list any for me, did you use any special options or do `rev` and `pr` behave differently?

If you think, it's worth it to fix 4.02 and 4.04 OCaml packages that depend on ounit, I'll go through them and add a

```nix
  doCheck = lib.versionAtLeast ocaml.version ounit.minimumOCamlVersion;
```

I myself really am not sure, it seems kinda sensible, but I guess if we do this for every such increase of `minimumOCamlVersion` this becomes a huge task?!
