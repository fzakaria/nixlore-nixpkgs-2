From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-spicified: init
Date: Fri, 18 Feb 2022 17:02:33 +0000
Message-ID: <111946.rc810184326@nixpkgs.nixlore.dev>
In-Reply-To: <111946.patch.4ba5b6e107e0@nixpkgs.nixlore.dev>
References: <111946@nixpkgs.nixlore.dev> <111946.patch.4ba5b6e107e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111946#discussion_r810184326
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-spicified/default.nix b/pkgs/applications/audio/spotify-spicified/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +      } \
> +      ${
> +        optionalString (customAppsString != "")
> +        ''custom_apps "${customAppsString}"''
> +      } \
> +      ${
> +        optionalString (spotifyLaunchFlags != "")
> +        ''spotify_launch_flags "${spotifyLaunchFlags}"''

Shouldn't this also be a list? https://github.com/khanhas/spicetify-cli/blob/242bde5afa936dcdc69efefb2d20c5e8b504e474/src/cmd/config.go#L56-L66
