From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.sponsorblock: init
Date: Wed, 22 Jul 2020 10:08:17 +0000
Message-ID: <92507.rc458683664@nixpkgs.nixlore.dev>
In-Reply-To: <92507.rc458593513@nixpkgs.nixlore.dev>
References: <92507@nixpkgs.nixlore.dev> <92507.rc458593513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92507#discussion_r458683664
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock.nix b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
> @@ -0,0 +1,52 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace sponsorblock.lua \
> +      --replace "python3" "${python3}/bin/python3" \
> +      --replace 'mp.find_config_file("scripts")' "\"$out/share/mpv/scripts\""
> +  '';
> +
> +  # Usage:
> +  # pkgs.mpv-with-scripts.override {

~~I get the following error: `error: attribute 'wrapMpv' missing`.~~
~~`wrapMpv` doesn't seem to be an exposed package.~~
~~It appears to be in all-packages.nix but it can't be found in my evaluation… strange…~~
The issue is that I was on the stable channel.

It's fixed and amended.
