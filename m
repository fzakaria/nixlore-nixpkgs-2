From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Various improvements (package, module, and documentation)
Date: Thu, 06 May 2021 14:20:52 +0000
Message-ID: <121925.rc627465440@nixpkgs.nixlore.dev>
In-Reply-To: <121925.r653474145@nixpkgs.nixlore.dev>
References: <121925@nixpkgs.nixlore.dev> <121925.r653474145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121925#discussion_r627465440
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -15,6 +15,8 @@ let
>       set -o errexit
>       if [ ! "$_SWAY_WRAPPER_ALREADY_EXECUTED" ]; then
>         ${extraSessionCommands}
> +       export XDG_SESSION_TYPE=wayland
> +       export XDG_CURRENT_DESKTOP=sway

If there's a reason not to set those modifying the default for `extraSessionCommands` would be better (but only works on NixOS, etc.). Or maybe before `extraSessionCommands` so one can use `unset` instead of setting `_SWAY_WRAPPER_ALREADY_EXECUTED` and (re)`exec`.
