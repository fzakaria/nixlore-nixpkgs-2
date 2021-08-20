From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 351.0.0 -> 353.0.0
Date: Fri, 20 Aug 2021 10:53:10 +0000
Message-ID: <134886.rc692855404@nixpkgs.nixlore.dev>
In-Reply-To: <134886.patch.e4448d48497d@nixpkgs.nixlore.dev>
References: <134886@nixpkgs.nixlore.dev> <134886.patch.e4448d48497d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134886#discussion_r692855404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -21,33 +21,33 @@ let
> [...]
>    }.${system};
>  
>  in stdenv.mkDerivation rec {
>    pname = "google-cloud-sdk";
> -  version = "351.0.0";
> +  version = "353.0.0";
>  
>    src = fetchurl (sources "${pname}-${version}" stdenv.hostPlatform.system);

This is missing a throw if the package is evaled on a none supported platform. Otherwise we get a syntax error.
