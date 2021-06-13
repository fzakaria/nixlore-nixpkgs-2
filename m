From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprspace: init at 0.1.2
Date: Sun, 13 Jun 2021 04:36:39 +0000
Message-ID: <126640.rc650468026@nixpkgs.nixlore.dev>
In-Reply-To: <126640.rc650378558@nixpkgs.nixlore.dev>
References: <126640@nixpkgs.nixlore.dev> <126640.rc650378558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126640#discussion_r650468026
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/hyprspace/default.nix b/pkgs/applications/networking/hyprspace/default.nix
> @@ -0,0 +1,27 @@
> +{ iproute2mac ? null, lib, stdenv, buildGoModule, fetchFromGitHub }:

Ok things.
- the convention is to pass arguments in order they are used, so you can put iproute2mac in the end.
- you need to pass iproute2mac in the all-packages file. Since it's part of darwin it should be something like
`hyprspace = callPackage ../applications/networking/hyprspace { inherit (darwin) iproute2mac; };`
After that the ci should pass. If you look at the bottom of the pr, next to x86_64 it says no attempt. If you look at the details it gives you the reason it failed.
