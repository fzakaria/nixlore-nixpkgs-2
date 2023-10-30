From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Mon, 30 Oct 2023 07:34:22 +0000
Message-ID: <247766.rc1375774410@nixpkgs.nixlore.dev>
In-Reply-To: <247766.rc1375521383@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev> <247766.rc1375521383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#discussion_r1375774410
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome-extensions.nix b/nixos/tests/gnome-extensions.nix
> @@ -0,0 +1,153 @@
> [...]
> +      imports = [ ./common/user-account.nix ];
> +
> +      # Install all extensions
> +      environment.systemPackages = lib.pipe pkgs.gnomeExtensions [
> +        (lib.filterAttrs (name: _: name != "buildShellExtension")) /* sigh */
> +        (lib.filterAttrs (name: _: name != "recurseForDerivations")) /* more sigh */
> +        lib.attrValues
> +      ];

That's equally hacky to me, but given we're in an untyped language everything's going to be ugly anyways, so I don't mind changing that
