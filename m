From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/package-management: replace name with pname&version
Date: Tue, 27 Jul 2021 19:57:56 +0000
Message-ID: <131718.rc677757415@nixpkgs.nixlore.dev>
In-Reply-To: <131718.rc677755901@nixpkgs.nixlore.dev>
References: <131718@nixpkgs.nixlore.dev> <131718.rc677755901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131718#discussion_r677757415
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/disnix/dysnomia/default.nix b/pkgs/tools/package-management/disnix/dysnomia/default.nix
> @@ -38,10 +38,11 @@ assert enableNginxWebApplication -> nginx != null;
> [...]
> -  name = "dysnomia-0.10.1";
> +stdenv.mkDerivation rec {
> +  pname = "dysnomia";
> +  version = "0.10.1";
>    src = fetchurl {
> -    url = "https://github.com/svanderburg/dysnomia/releases/download/dysnomia-0.10.1/dysnomia-0.10.1.tar.gz";
> +    url = "https://github.com/svanderburg/dysnomia/releases/download/dysnomia-${version}/dysnomia-${version}.tar.gz";
>      sha256 = "0w9601g8zpaxrmynx6mh8zz85ldpb8psp7cc6ls8v3srjpj1l5n3";

i thought the only thing, that will change in the future is the whole URL or only the `version`. So yes i could change it, but i do not see any benefit from it. I even think this is easier to debug when updating.
