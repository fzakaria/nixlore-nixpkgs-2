From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Sat, 05 Mar 2022 20:32:00 +0000
Message-ID: <160972.rc820145308@nixpkgs.nixlore.dev>
In-Reply-To: <160972.patch.e0fcacf6f2c6@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev> <160972.patch.e0fcacf6f2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#discussion_r820145308
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -23,6 +24,7 @@ let
>         ${extraSessionCommands}
>         export _SWAY_WRAPPER_ALREADY_EXECUTED=1
>       fi
> +   '' + lib.optionalString dbusSupport ''

won't this mean that if dbus support is not enabled then the baseWrapper won't have a `exec ${sway}/bin/sway "$@"`
