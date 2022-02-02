From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] levuaska-gtk-theme: init at 1.0
Date: Wed, 02 Feb 2022 12:56:28 +0000
Message-ID: <157654.rc797577946@nixpkgs.nixlore.dev>
In-Reply-To: <157654.patch.f2c677b026ab@nixpkgs.nixlore.dev>
References: <157654@nixpkgs.nixlore.dev> <157654.patch.f2c677b026ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157654#discussion_r797577946
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/levuaska-gtk-theme/default.nix b/pkgs/data/themes/levuaska-gtk-theme/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, autoreconfHook, gtk_engines }:
> +
> +stdenv.mkDerivation {

Themes don't *usually* need the full `stdenv`, as sometimes compiling with `cc` isn't needed. Is this the case as well? Please check building with `stdenvNoCC` instead.
