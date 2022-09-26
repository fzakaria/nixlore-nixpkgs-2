From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Mon, 26 Sep 2022 19:03:09 +0000
Message-ID: <188389.rc980399832@nixpkgs.nixlore.dev>
In-Reply-To: <188389.patch.8b22ca72cff3@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev> <188389.patch.8b22ca72cff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#discussion_r980399832
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
> @@ -10,6 +10,11 @@ buildDunePackage rec {
> [...]
> +  # Make compatible with cstruct 6.1.0
> +  postPatch = ''
> +    substituteInPlace src/ramdisk.ml --replace 'Cstruct.len' 'Cstruct.length'
> +  '';
> +
>    minimalOCamlVersion = "4.06";
>  
>    propagatedBuildInputs = [ io-page mirage-block ];

![image](https://user-images.githubusercontent.com/5861043/192358641-ffc4caae-d230-431e-91ae-9cbd978386a9.png)

> requires = "cstruct io-page lwt mirage-block"

Does this package work properly in downstream despite missing `cstruct` and `lwt` as propagated?
