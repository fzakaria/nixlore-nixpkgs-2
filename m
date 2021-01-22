From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parachute: init at 0.9.1
Date: Fri, 22 Jan 2021 09:43:16 +0000
Message-ID: <110430.rc562508690@nixpkgs.nixlore.dev>
In-Reply-To: <110430.rc562508445@nixpkgs.nixlore.dev>
References: <110430@nixpkgs.nixlore.dev> <110430.rc562508445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110430#discussion_r562508690
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/3rdparty/kwin/scripts/krohnkite.nix b/pkgs/desktops/plasma-5/3rdparty/kwin/scripts/krohnkite.nix
> @@ -22,10 +22,8 @@ mkDerivation rec {
>    # 2. plasmapkg2 doesn't copy metadata.desktop into place, so we do that manually
>    installPhase = ''
>      runHook preInstall
> -
> -    plasmapkg2 --type kwinscript --install ${src}/res/ --packageroot $out/share/kwin/scripts
> -    install -Dm644 ${src}/res/metadata.desktop $out/share/kservices5/krohnkite.desktop
> -
> +    plasmapkg2 --type kwinscript --install ${src} --packageroot $out/share/kwin/scripts

That... should not have happened.
