From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigervnc: add support for darwin
Date: Fri, 20 May 2022 20:47:18 +0000
Message-ID: <173797.rc878536042@nixpkgs.nixlore.dev>
In-Reply-To: <173797.patch.1d75d656e002@nixpkgs.nixlore.dev>
References: <173797@nixpkgs.nixlore.dev> <173797.patch.1d75d656e002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173797#discussion_r878536042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/tigervnc/default.nix b/pkgs/tools/admin/tigervnc/default.nix
> @@ -76,31 +92,70 @@ stdenv.mkDerivation rec {
> [...]
> +    gettext
> +  ] ++ lib.optionals stdenv.isLinux (with xorg; [
> +    fontutil
> +    libtool
> +    makeWrapper
> +    utilmacros
> +    zlib
> +  ] ++ xorg.xorgserver.nativeBuildInputs);

Why do we need this?
