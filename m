From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.pprint: 20171003 -> 20200410
Date: Sun, 13 Jun 2021 14:01:50 +0000
Message-ID: <125894.rc650531185@nixpkgs.nixlore.dev>
In-Reply-To: <125894.patch.6fb635a9ee9a@nixpkgs.nixlore.dev>
References: <125894@nixpkgs.nixlore.dev> <125894.patch.6fb635a9ee9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125894#discussion_r650531185
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pprint/default.nix b/pkgs/development/ocaml-modules/pprint/default.nix
> @@ -1,38 +1,20 @@
> [...]
> +buildDunePackage rec {
> +  pname = "pprint";
> +  version = "20200410";
>  
>    src = fetchurl {
> -    url = "http://gallium.inria.fr/~fpottier/pprint/pprint-${param.version}.tar.gz";
> -    inherit (param) sha256;
> +    url = "https://github.com/fpottier/pprint/archive/refs/tags/${version}.tar.gz";

Please use `fetchzip` (or `fetchFromGitHub`) for this kind of URL.
