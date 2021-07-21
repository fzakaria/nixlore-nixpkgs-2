From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tdesktop: fix calls and voice chat and clean up tg_owt
Date: Wed, 21 Jul 2021 06:38:53 +0000
Message-ID: <130827.rc673699637@nixpkgs.nixlore.dev>
In-Reply-To: <130827.patch.548ff797656e@nixpkgs.nixlore.dev>
References: <130827@nixpkgs.nixlore.dev> <130827.patch.548ff797656e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130827#discussion_r673699637
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix
> @@ -24,15 +24,15 @@ stdenv.mkDerivation {
> [...]
> +    libX11 libXtst libXcomposite libXdamage libXext libXrender libXrandr libXi
>      glib abseil-cpp pcre util-linuxMinimal libselinux libsepol pipewire
> -    libXi
>    ];
>  
> -  cmakeFlags = [
> -    # Building as a shared library isn't officially supported and currently broken:
> -    "-DBUILD_SHARED_LIBS=OFF"

That's not a good idea, tg_owt has no stable ABI and share build is community supported (breaks after each big update and requires a long time to be fixed)
