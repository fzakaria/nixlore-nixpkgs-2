From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chore: Use python with dbus in pidgin
Date: Wed, 24 Mar 2021 12:08:29 +0000
Message-ID: <117408.rc600417956@nixpkgs.nixlore.dev>
In-Reply-To: <117408.patch.f3c739f4792e@nixpkgs.nixlore.dev>
References: <117408@nixpkgs.nixlore.dev> <117408.patch.f3c739f4792e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117408#discussion_r600417956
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

```suggestion
    python = python.withPackages (p: with p; [ dbus-python ]);
```
