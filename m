From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] 1password-gui: 8.0.34 - 8.1.1
Date: Thu, 15 Jul 2021 19:53:37 +0000
Message-ID: <130270.rc670763328@nixpkgs.nixlore.dev>
In-Reply-To: <130270.rc670658182@nixpkgs.nixlore.dev>
References: <130270@nixpkgs.nixlore.dev> <130270.rc670658182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130270#discussion_r670763328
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

> We release 1Password every week, so I have to do the override every week.

Thats actually pretty easy. Just replace the version in your overlay, invalidate the hash, rebuild and then update the hash.

> I guess, why is this not an okay feature for a derivation?

Because it is nowhere used in nixpkgs. We can't accumulate features for everyone that are unused normally.

Maybe adding an update script would solve the problem. Then updating would be super easy.
