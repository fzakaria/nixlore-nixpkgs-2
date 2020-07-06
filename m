From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.sponsorblock: init
Date: Mon, 06 Jul 2020 23:16:52 +0000
Message-ID: <92507.rc450526653@nixpkgs.nixlore.dev>
In-Reply-To: <92507.rc450492245@nixpkgs.nixlore.dev>
References: <92507@nixpkgs.nixlore.dev> <92507.rc450492245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92507#discussion_r450526653
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock.nix b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  postPatch = let
> +    # This plugin needs to write the assigned user ID and its blocklist somewhere.
> +    # By default, it attempts to write those files at the location of the scripts,
> +    # which isn't possible because the nix store is read-only.
> +    dataDir = "/tmp";

I think it would be adequate to make a PR upstream to have the lua code lookup `$XDG_DATA_DIR/mpv/scripts/sponsorblock.txt` or default to the old behaviour. Then we can use such PR as patch waiting à release.
