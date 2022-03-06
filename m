From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Sun, 06 Mar 2022 20:22:41 +0000
Message-ID: <160972.rc820282214@nixpkgs.nixlore.dev>
In-Reply-To: <160972.patch.e0fcacf6f2c6@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev> <160972.patch.e0fcacf6f2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#discussion_r820282214
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -27,7 +28,7 @@ let
>         export DBUS_SESSION_BUS_ADDRESS
>         exec ${sway}/bin/sway "$@"
>       else
> -       exec ${dbus}/bin/dbus-run-session ${sway}/bin/sway "$@"
> +       exec ${if !dbusSupport then "" else "${dbus}/bin/dbus-run-session"} ${sway}/bin/sway "$@"

optionalString would have been better https://github.com/NixOS/nixpkgs/blob/f8073ff44c8d06a354622cf5ced7d9d854c61f2a/lib/strings.nix#L187-L202
