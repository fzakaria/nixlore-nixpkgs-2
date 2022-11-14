From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virt-viewer: migrate to libsoup_3
Date: Mon, 14 Nov 2022 03:19:34 +0000
Message-ID: <201098.rc1021043190@nixpkgs.nixlore.dev>
In-Reply-To: <201098.patch.ef78c0811bff@nixpkgs.nixlore.dev>
References: <201098@nixpkgs.nixlore.dev> <201098.patch.ef78c0811bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201098#discussion_r1021043190
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-viewer/default.nix b/pkgs/applications/virtualization/virt-viewer/default.nix
> @@ -78,21 +77,23 @@ stdenv.mkDerivation rec {
> [...]
>  
>    strictDeps = true;
>  
>    postPatch = ''
>      patchShebangs build-aux/post_install.py
>    '';
>  
> +  NIX_CFLAGS_COMPILE = "-Wno-error";

```suggestion
  NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
```
