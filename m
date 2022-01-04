From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 14:07:23 +0000
Message-ID: <153426.rc778106377@nixpkgs.nixlore.dev>
In-Reply-To: <153426.rc778029233@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.rc778029233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r778106377
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/media-session.nix b/pkgs/development/libraries/pipewire/media-session.nix
> @@ -48,13 +48,32 @@ let
> [...]
> +      # Without this, the build will fail with:
> +      #   ERROR: Tried to access unknown option "session-managers".
> +      # pipewire-media-session doesn't have a "session-managers" option so
> +      # it seems as if it wans to access pkgs.pipewire, which does have it
> +      # and sets it to the empty string.
> +      sed -Ei "
> +        s@if get_option.*@if true@
> +      " source/systemd/system/meson.build

I like the idea of directly referencing the patch and letting builds fail as soon as they are not applicable anymore. I've done the same for [fixing `rootprefix`](https://gitlab.freedesktop.org/pipewire/media-session/-/commit/2ff6b0baec7325dde229013b9d37c93f8bc7edee.diff) after creating [an upstream PR]( https://gitlab.freedesktop.org/pipewire/media-session/-/merge_requests/28).
