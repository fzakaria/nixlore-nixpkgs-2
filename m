From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets: fix pygobject issues
Date: Wed, 03 Aug 2022 14:33:30 +0000
Message-ID: <184871.rc936742548@nixpkgs.nixlore.dev>
In-Reply-To: <184871.rc936285487@nixpkgs.nixlore.dev>
References: <184871@nixpkgs.nixlore.dev> <184871.rc936285487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184871#discussion_r936742548
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -63,6 +63,10 @@ python3Packages.buildPythonApplication rec {
>      unidecode
>    ] ++ (concatMap (p: p.propagatedBuildInputs) (attrValues enabledPlugins));
>  
> +  propagatedNativeBuildInputs = [

- `nativeBuildInputs` works as well
- without adding `nativeBuildInputs` or `propagatedNativeBuildInputs` gives the error in the issue linked
- having `nativeBuildInputs`/`propagatedNativeBuildInputs` and removing the gobject from `propagatedBuildInputs` gives the error in the issue linked
