From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune-configurator: 2.9.3 -> 3.7.1
Date: Wed, 29 Mar 2023 22:39:25 +0000
Message-ID: <223745.rc1152555105@nixpkgs.nixlore.dev>
In-Reply-To: <223745.patch.f3110378434d@nixpkgs.nixlore.dev>
References: <223745@nixpkgs.nixlore.dev> <223745.patch.f3110378434d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223745#discussion_r1152555105
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bitstring/ppx.nix b/pkgs/development/ocaml-modules/bitstring/ppx.nix
> @@ -9,7 +9,9 @@ else
>  
>  buildDunePackage rec {
>    pname = "ppx_bitstring";
> -  inherit (bitstring) version useDune2 src;
> +  inherit (bitstring) version src;
> +
> +  duneVersion = "3";

```suggestion
  inherit (bitstring) version duneVersion src;
```

Same for many other package ? It could then be automated (just one sed)
