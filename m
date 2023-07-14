From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bitw: init at unstable-2023-04-08
Date: Fri, 14 Jul 2023 21:56:35 +0000
Message-ID: <243544.rc1264203868@nixpkgs.nixlore.dev>
In-Reply-To: <243544.patch.6b03dac9d4b9@nixpkgs.nixlore.dev>
References: <243544@nixpkgs.nixlore.dev> <243544.patch.6b03dac9d4b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243544#discussion_r1264203868
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
> @@ -189,6 +198,12 @@ let
> [...]
>            )
>            assert password.strip() == "${storedPassword}"
> +
> +      with subtest("get the password from the freedesktop secrets api"):
> +          client.succeed("sudo -iu alice mkdir -p /home/alice/.config/bitw")
> +          client.succeed("sudo -iu alice cp ${bitwConfig} /home/alice/.config/bitw/config")
> +          client.succeed("sudo -iu alice env PASSWORD=${userPassword} bitw login")
> +          # todo: start a proper session for alice, in which bitw will ideally be started through dbus activation when `secret-tool` is used.

If anyone already knows how to do this (especially the "start a proper session in a nixos test part"), input is welcome.
