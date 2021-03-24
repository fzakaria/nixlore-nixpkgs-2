From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chore: Use python with dbus in pidgin
Date: Wed, 24 Mar 2021 16:44:23 +0000
Message-ID: <117408.rc600665789@nixpkgs.nixlore.dev>
In-Reply-To: <117408.rc600417956@nixpkgs.nixlore.dev>
References: <117408@nixpkgs.nixlore.dev> <117408.rc600417956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117408#discussion_r600665789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
> @@ -29,11 +29,13 @@ let unwrapped = stdenv.mkDerivation rec {
>  
>    NIX_CFLAGS_COMPILE = "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0";
>  
> -  buildInputs = [
> +  buildInputs = let
> +    python-with-dbus = python.withPackages (pp: with pp; [ dbus-python ]);

It is probably cleaner when we name it but I don't see a reason to give it a special name.
