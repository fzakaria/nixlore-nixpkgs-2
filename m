From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigervnc: add support for darwin
Date: Fri, 20 May 2022 20:47:36 +0000
Message-ID: <173797.rc878536182@nixpkgs.nixlore.dev>
In-Reply-To: <173797.patch.1d75d656e002@nixpkgs.nixlore.dev>
References: <173797@nixpkgs.nixlore.dev> <173797.patch.1d75d656e002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173797#discussion_r878536182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/tigervnc/default.nix b/pkgs/tools/admin/tigervnc/default.nix
> @@ -76,31 +92,70 @@ stdenv.mkDerivation rec {
> [...]
> +    makeWrapper
> +    utilmacros
> +    zlib
> +  ] ++ xorg.xorgserver.nativeBuildInputs);
>  
> -  propagatedBuildInputs = xorg.xorgserver.propagatedBuildInputs;
> +  propagatedBuildInputs = lib.optional stdenv.isLinux
> +    xorg.xorgserver.propagatedBuildInputs;

Why do we need this?
