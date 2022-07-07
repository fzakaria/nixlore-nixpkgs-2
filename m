From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cstruct: 6.0.1 -> 6.1.0
Date: Thu, 07 Jul 2022 14:16:02 +0000
Message-ID: <180436.rc915927970@nixpkgs.nixlore.dev>
In-Reply-To: <180436.patch.666a5b443734@nixpkgs.nixlore.dev>
References: <180436@nixpkgs.nixlore.dev> <180436.patch.666a5b443734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180436#discussion_r915927970
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
> @@ -10,7 +10,14 @@ buildDunePackage rec {
> [...]
> +  # Make tests compatible with alcotest 1.4.0
> +  postPatch = ''
> +    substituteInPlace test/tests.ml --replace 'Fmt.kstrf Alcotest.fail' 'Fmt.kstrf (fun s -> Alcotest.fail s)'
> +
> +    substituteInPlace src/ramdisk.ml --replace 'Cstruct.len' 'Cstruct.length'
> +  '';
> +
> +  minimumOCamlVersion = "4.06";

```suggestion
  minimalOCamlVersion = "4.06";
```
