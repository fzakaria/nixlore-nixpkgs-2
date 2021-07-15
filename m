From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] 1password-gui: 8.0.34 - 8.1.1
Date: Thu, 15 Jul 2021 17:21:51 +0000
Message-ID: <130270.rc670667209@nixpkgs.nixlore.dev>
In-Reply-To: <130270.rc670658182@nixpkgs.nixlore.dev>
References: <130270@nixpkgs.nixlore.dev> <130270.rc670658182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130270#discussion_r670667209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -28,15 +28,19 @@
>  , nss
>  , pango
>  , systemd
> +, udev
>  , xdg-utils
> +, ver ? "8.1.1"
> +, hash ? "0y39sfhj9xrgprh01i9apzfkqzm6pdhjc8x59x5p5djjjvxbcwmy"
> +, channel ? "stable"

> If I leave out src in my override, it doesn't get the replacement hash or version.

Yeah, because it is fixed output and the hash is not invalidated when the version changes.

> By contrast, if I make ver, hash and channel into parameters, I can override the derivation like this:

Please don't add that to packages where it is not really needed which is not the case here.
