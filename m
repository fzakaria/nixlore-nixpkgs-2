From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move systemd-lib.nix and systemd-unit-options.nix into utils
Date: Sun, 21 Nov 2021 22:29:59 +0000
Message-ID: <146815.rc753863729@nixpkgs.nixlore.dev>
In-Reply-To: <146815.patch.851495a752f9@nixpkgs.nixlore.dev>
References: <146815@nixpkgs.nixlore.dev> <146815.patch.851495a752f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146815#discussion_r753863729
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -1,4 +1,4 @@
> -pkgs: with pkgs.lib;
> +{ lib, config, pkgs }: with lib;

It's not great that there's more wiring now, but I think we'll have to wait with systemd refactoring, as mentioned in the earlier comment.
I guess that's just the faith of "utils", to grow all sorts of weird dependencies, because everyone wants to use them for their own distinct purposes. I hope we'll remove it altogether in the future.
