From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Wed, 15 Nov 2023 11:23:27 +0000
Message-ID: <260580.rc1394068513@nixpkgs.nixlore.dev>
In-Reply-To: <260580.rc1391334539@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.rc1391334539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1394068513
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
> @@ -1,111 +1,28 @@
> [...]
> -    substituteInPlace $out/share/applications/viber.desktop \
> -      --replace /opt/viber/Viber $out/opt/viber/Viber \
> -      --replace /usr/share/ $out/share/
> +{ callPackage, buildFHSEnv }:
> +let
> +  unwrapped = callPackage ./unwrapped.nix { };
> +in
> +buildFHSEnv

Which `patchelf` are you referring to? The one in the unwrapped package? I find that the `patchelf` helps greatly to actually find the missing libraries because it goes through all the bundled libraries too. 

I initially tried to avoid using `buildFHSEnv` but unfortunately the bundled Qt library version is 6.5 and there have been various issues with the 6.6 version that is currently available in unstable, so I had to use the bundled one which looks into FHS paths for just a few dependencies. 

I've since been in contact with the Qt maintainers for the issues and hopefully I will be able to purge the bundled dependencies once the patches are in.
