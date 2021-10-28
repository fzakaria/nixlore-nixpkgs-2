From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimage: support pname+version for wrapType2
Date: Thu, 28 Oct 2021 11:47:06 +0000
Message-ID: <143347.rc738308186@nixpkgs.nixlore.dev>
In-Reply-To: <143347.patch.db44b28a061f@nixpkgs.nixlore.dev>
References: <143347@nixpkgs.nixlore.dev> <143347.patch.db44b28a061f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143347#discussion_r738308186
X-GitHub-Login: figsoda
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

```suggestion
  wrapType2 = args@{ name ? "${args.pname}-${args.version}", src, extraPkgs ? pkgs: [ ], ... }: wrapAppImage
```
