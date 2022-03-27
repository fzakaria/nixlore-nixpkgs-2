From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop-appimage: refactor - added desktop entry
Date: Sun, 27 Mar 2022 14:10:46 +0000
Message-ID: <165848.rc835913478@nixpkgs.nixlore.dev>
In-Reply-To: <165848.patch.fc5e712dcc2a@nixpkgs.nixlore.dev>
References: <165848@nixpkgs.nixlore.dev> <165848.patch.fc5e712dcc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165848#discussion_r835913478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/session-desktop-appimage/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop-appimage/default.nix
> @@ -1,16 +1,42 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share/applications/
> +    cp -r bin $out/bin
> +    cp ${icon} $out/share/applications/
> +    cp ${./session-desktop.desktop} $out/share/applications/session-desktop.desktop

Please use makeDesktopItem.
