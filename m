From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthingtray: 1.3.1 -> 1.3.2
Date: Wed, 01 Mar 2023 16:51:23 +0000
Message-ID: <209062.rc1122046422@nixpkgs.nixlore.dev>
In-Reply-To: <209062.rc1061904834@nixpkgs.nixlore.dev>
References: <209062@nixpkgs.nixlore.dev> <209062.rc1061904834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209062#discussion_r1122046422
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -19,30 +19,24 @@
>  , kioPluginSupport ? true
>  , plasmoidSupport  ? true
>  , systemdSupport ? true
> +# It is possible to set via this option the exec path that is found in the
> +# generated `~/.config/autostart/syncthingtray.desktop` file. See
> +# https://github.com/NixOS/nixpkgs/issues/199596#issuecomment-1310136382 If you
> +# use home-manager for example, you might need to change this path.
> +, autostartExecPath ? "/run/current-system/sw/bin/syncthingtray"

> Doesn't it support relative path (`syncthingtray`) in the desktop file? I was under the impression that was preferred, because it avoids bitrot and doesn't require hardcoding anything.

I'm working now with upstream on making it automatically detect the path of the `syncthingtray`, in case it is wrapped. However, I still think that using this path - `/run/current-system/...` is better, since it doesn't change when your update your system.
