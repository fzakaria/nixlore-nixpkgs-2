From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvScripts.uosc: init at 4.6.0
Date: Tue, 07 Mar 2023 09:16:48 +0000
Message-ID: <219909.rc1127567499@nixpkgs.nixlore.dev>
In-Reply-To: <219909.patch.19f0a78c1952@nixpkgs.nixlore.dev>
References: <219909@nixpkgs.nixlore.dev> <219909.patch.19f0a78c1952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219909#discussion_r1127567499
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/uosc.nix b/pkgs/applications/video/mpv/scripts/uosc.nix
> @@ -0,0 +1,44 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace scripts/uosc.lua \
> +      --replace "mp.find_config_file('scripts')" "\"$out/share/mpv/scripts\""
> +  '';
> +
> +  dontBuild = true;
> +
> +  installPhase = ''

Decorate with the `runHook`s.
