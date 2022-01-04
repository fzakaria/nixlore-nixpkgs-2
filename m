From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 12:01:39 +0000
Message-ID: <153426.rc778029233@nixpkgs.nixlore.dev>
In-Reply-To: <153426.patch.7678a5848c05@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.patch.7678a5848c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r778029233
X-GitHub-Login: jtojnar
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

Sounds like a omission when it was split out. Could you please submit a MR upstream?
