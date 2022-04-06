From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koules: init at 1.4
Date: Wed, 06 Apr 2022 12:30:04 +0000
Message-ID: <108990.rc843887766@nixpkgs.nixlore.dev>
In-Reply-To: <108990.rc611202394@nixpkgs.nixlore.dev>
References: <108990@nixpkgs.nixlore.dev> <108990.rc611202394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108990#discussion_r843887766
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/koules/default.nix b/pkgs/games/koules/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 xkoules $out/bin/xkoules
> +    install -Dm755 koules.sndsrv.linux $out/lib/koules.sndsrv.linux
> +    install -m644 sounds/* $out/lib/
> +    install -Dm644 Koules.xpm $out/share/pixmaps/koules.xpm
> +    install -Dm644 ${desktopItem}/share/applications/koules.desktop $out/share/applications/koules.desktop

Good idea, will do so in incoming force-push (one year ago, when I first composed this pull request, I probably didn't yet know about `installDesktopItem`)
