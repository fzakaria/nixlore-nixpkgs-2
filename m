From: "axgfn" <axgfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmonadctl: init at 0.17.0
Date: Tue, 12 Jul 2022 22:55:10 +0000
Message-ID: <181163.rc919496517@nixpkgs.nixlore.dev>
In-Reply-To: <181163.rc918803367@nixpkgs.nixlore.dev>
References: <181163@nixpkgs.nixlore.dev> <181163.rc918803367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181163#discussion_r919496517
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/xmonad/xmonadctl.nix b/pkgs/applications/window-managers/xmonad/xmonadctl.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, lib, fetchFromGitHub, ghcWithPackages, ... }:
> +
> +let xmonadctlEnv = ghcWithPackages (self: [ self.xmonad-contrib self.X11 ]);
> +in stdenv.mkDerivation rec {
> +  pname = "xmonadctl";
> +  version = "0.17.0";
> +
> +  src = fetchFromGitHub {

This is now already done upstream and will be included in the next release. With any luck, `xmonadctl` will only ever need to be updated once (for the 0.18.0 release or whatever the next version number is).
