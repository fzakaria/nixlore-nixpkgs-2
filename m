From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.youtube-quality: replace with mpvScripts.quality-menu v4.1.0
Date: Sun, 16 Jul 2023 12:10:22 +0000
Message-ID: <243354.rc1264672158@nixpkgs.nixlore.dev>
In-Reply-To: <243354.rc1264669076@nixpkgs.nixlore.dev>
References: <243354@nixpkgs.nixlore.dev> <243354.rc1264669076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243354#discussion_r1264672158
X-GitHub-Login: Kranzes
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

Yeah, having some sort of builder for mpv scripts could be nice. But I'm not gonna work on it because I don't even use any mpv scripts, I was just requested to package something.
