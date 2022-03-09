From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Wed, 09 Mar 2022 01:51:29 +0000
Message-ID: <160972.rc822222533@nixpkgs.nixlore.dev>
In-Reply-To: <160972.rc820282214@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev> <160972.rc820282214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#discussion_r822222533
X-GitHub-Login: ghost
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

Thank you; I will use that next time.
