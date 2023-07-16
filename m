From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.youtube-quality: replace with mpvScripts.quality-menu v4.1.0
Date: Sun, 16 Jul 2023 11:51:38 +0000
Message-ID: <243354.rc1264669076@nixpkgs.nixlore.dev>
In-Reply-To: <243354.patch.5a67e7be68d6@nixpkgs.nixlore.dev>
References: <243354@nixpkgs.nixlore.dev> <243354.patch.5a67e7be68d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243354#discussion_r1264669076
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/quality-menu.nix b/pkgs/applications/video/mpv/scripts/quality-menu.nix
> @@ -0,0 +1,38 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/mpv/scripts
> +    cp quality-menu.lua $out/share/mpv/scripts
> +  '' + lib.optionalString oscSupport ''
> +    cp quality-menu-osc.lua $out/share/mpv/scripts

Would be nice to have this automatically installed by the wrapper too. Perhaps a `passthru.extraScripts` argument?
