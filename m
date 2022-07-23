From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Sat, 23 Jul 2022 20:05:03 +0000
Message-ID: <182405.rc928160117@nixpkgs.nixlore.dev>
In-Reply-To: <182405.rc928120416@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev> <182405.rc928120416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#discussion_r928160117
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  preInstall = ''
> +    chmod +x ../build-aux/meson/postinstall.py
> +    patchShebangs ../build-aux/meson/postinstall.py
> +    substituteInPlace ../build-aux/meson/postinstall.py \
> +      --replace /usr/local $out
> +    substituteInPlace ../build-aux/meson/postinstall.py \
> +      --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"

This is something that would need to be modified on the source code of furtherance right? I'm not the developer, just packaging it for nix!
