From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: use node18 + other fixes
Date: Sun, 21 May 2023 14:56:27 +0000
Message-ID: <233053.rc1199781321@nixpkgs.nixlore.dev>
In-Reply-To: <233053.patch.21cd3ea8b883@nixpkgs.nixlore.dev>
References: <233053@nixpkgs.nixlore.dev> <233053.patch.21cd3ea8b883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233053#discussion_r1199781321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
> @@ -1,85 +1,91 @@
> [...]
> +      pushd $out$npmRootPath
> 
>        mv config/enc.js.template $out/libexec/enc.js
>        mv LICENSE Readme.md $out/share/doc/epgstation
>        mv doc/* $out/share/doc/epgstation
> -      sed 's/@DESCRIPTION@/${drv.meta.description}/g' ${./epgstation.1} \
> +      sed 's/@DESCRIPTION@/${meta.description}/g' ${./epgstation.1} \
>          | ${gzip}/bin/gzip > $out/share/man/man1/epgstation.1.gz

```suggestion
      sed 's/@DESCRIPTION@/${meta.description}/g' ${./epgstation.1} > epgstation.1
      installManPage epgstation.1
```
