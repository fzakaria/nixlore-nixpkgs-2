From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] googleearth-pro: fix xkb keyboard and use nixpkgs libs
Date: Mon, 26 Apr 2021 09:55:22 +0000
Message-ID: <120449.rc620146760@nixpkgs.nixlore.dev>
In-Reply-To: <120449.patch.0cf4190344d1@nixpkgs.nixlore.dev>
References: <120449@nixpkgs.nixlore.dev> <120449.patch.0cf4190344d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120449#discussion_r620146760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
> @@ -89,15 +129,30 @@ stdenv.mkDerivation rec {
> [...]
>    # wayland is not supported by Qt included in binary package, so make sure it uses xcb
> -  fixupPhase = ''
> -    wrapProgram $out/bin/googleearth-pro --set QT_QPA_PLATFORM xcb
> +  postFixup = ''
> +    wrapProgram $out/bin/googleearth-pro \
> +      --set QT_QPA_PLATFORM xcb \
> +      --set QT_XKB_CONFIG_ROOT "${xkeyboardconfig}/share/X11/xkb"
>    '';

Please update the homepage to https://www.google.com/earth/.
