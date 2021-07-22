From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenModelica 1.17.0 package
Date: Thu, 22 Jul 2021 10:02:13 +0000
Message-ID: <122828.rc674661685@nixpkgs.nixlore.dev>
In-Reply-To: <122828.patch.5c8561f11aac@nixpkgs.nixlore.dev>
References: <122828@nixpkgs.nixlore.dev> <122828.patch.5c8561f11aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122828#discussion_r674661685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmodelica/omlibrary/fakegit.nix b/pkgs/applications/science/misc/openmodelica/omlibrary/fakegit.nix
> @@ -0,0 +1,53 @@
> +{ lib, stdenv, fetchgit, bash }:
> +let
> +  mkscript = path: text: ''
> +    mkdir -pv `dirname ${path}`
> +    cat > ${path} <<"EOF"
> +    #!${bash}/bin/bash
> +    ME=`basename ${path}`

```suggestion
    ME=$(basename ${path})
```
