From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.night-theme-switcher: 19 -> 36
Date: Sat, 22 Aug 2020 20:49:24 +0000
Message-ID: <95950.rc475137119@nixpkgs.nixlore.dev>
In-Reply-To: <95950.patch.a994d834b404@nixpkgs.nixlore.dev>
References: <95950@nixpkgs.nixlore.dev> <95950.patch.a994d834b404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95950#discussion_r475137119
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/night-theme-switcher/default.nix b/pkgs/desktops/gnome-3/extensions/night-theme-switcher/default.nix
> @@ -1,27 +1,23 @@
> [...]
>  
>    uuid = "nightthemeswitcher@romainvigier.fr";
>  
>    installPhase = ''
> -    runHook preInstall
>      mkdir -p $out/share/gnome-shell/extensions/
> -    cp -r src/ $out/share/gnome-shell/extensions/${uuid}
> -    runHook postInstall

runHook should not be removed when the install phase is overridden, like ot is here.
