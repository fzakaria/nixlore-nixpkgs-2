From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets: fix pygobject issues
Date: Wed, 03 Aug 2022 20:04:21 +0000
Message-ID: <184871.rc937084714@nixpkgs.nixlore.dev>
In-Reply-To: <184871.rc936285487@nixpkgs.nixlore.dev>
References: <184871@nixpkgs.nixlore.dev> <184871.rc936285487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184871#discussion_r937084714
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -63,6 +63,10 @@ python3Packages.buildPythonApplication rec {
>      unidecode
>    ] ++ (concatMap (p: p.propagatedBuildInputs) (attrValues enabledPlugins));
>  
> +  propagatedNativeBuildInputs = [

> Do you think `gobject-introspection` should be removed from `propagatedBuildInputs` and just put in to `buildInputs` as well then?

Yes please! Good idea, that would be more accurate!
