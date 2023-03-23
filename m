From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't hardcode /nix/store (no rebuilds changes)
Date: Thu, 23 Mar 2023 18:32:18 +0000
Message-ID: <222766.rc1146656849@nixpkgs.nixlore.dev>
In-Reply-To: <222766@nixpkgs.nixlore.dev>
References: <222766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222766#discussion_r1146656849
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pick-colour-picker/default.nix b/pkgs/applications/graphics/pick-colour-picker/default.nix
> @@ -41,7 +41,7 @@ buildPythonPackage rec {
>  
>    fixupIconPath = ''
>      pickLoc="$out/${python.sitePackages}/pick"
> -    shareLoc=$(echo "$out/${python.sitePackages}/nix/store/"*)
> +    shareLoc=$(echo "$out/${python.sitePackages}${builtins.storeDir}/"*)

`/nix/store` appearing under `$out/${python.sitePackages}`? Looks like `pick-colour-picker` is not well-packaged.

EDIT: opened #222774.
