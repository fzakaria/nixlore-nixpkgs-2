From: "axgfn" <axgfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmonadctl: init at 0.17.0
Date: Tue, 12 Jul 2022 18:52:42 +0000
Message-ID: <181163.rc919302984@nixpkgs.nixlore.dev>
In-Reply-To: <181163.rc918803367@nixpkgs.nixlore.dev>
References: <181163@nixpkgs.nixlore.dev> <181163.rc918803367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181163#discussion_r919302984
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

Sure, I'll open up an issue for this. I would note, though, that this script is extremely simple and will likely continue to work fine even if it's not updated in sync with xmonad-contrib.
