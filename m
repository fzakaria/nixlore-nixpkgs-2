From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimage: support pname+version for wrapType2
Date: Thu, 28 Oct 2021 11:58:04 +0000
Message-ID: <143347.rc738316069@nixpkgs.nixlore.dev>
In-Reply-To: <143347.rc738308186@nixpkgs.nixlore.dev>
References: <143347@nixpkgs.nixlore.dev> <143347.rc738308186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143347#discussion_r738316069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -48,7 +48,7 @@ rec {
>        runScript = "appimage-exec.sh -w ${src} --";
>      } // (removeAttrs args (builtins.attrNames (builtins.functionArgs wrapAppImage))));
>  
> -  wrapType2 = args@{ name, src, extraPkgs ? pkgs: [ ], ... }: wrapAppImage
> +  wrapType2 = args@{ pname, version, name ? "${pname}-${version}", src, extraPkgs ? pkgs: [ ], ... }: wrapAppImage

That only works for wrapType2. wrapAppImage needs to remove the attrs in line 48 and extract does not capture the args in a var.
