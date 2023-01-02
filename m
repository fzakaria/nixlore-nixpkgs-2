From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clickup: init at 3.1.2
Date: Mon, 02 Jan 2023 11:50:30 +0000
Message-ID: <208733.rc1059987125@nixpkgs.nixlore.dev>
In-Reply-To: <208733.rc1059978408@nixpkgs.nixlore.dev>
References: <208733@nixpkgs.nixlore.dev> <208733.rc1059978408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208733#discussion_r1059987125
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/clickup/default.nix b/pkgs/applications/office/clickup/default.nix
> @@ -0,0 +1,69 @@
> +{ lib, stdenv, fetchurl, appimageTools, makeWrapper, undmg, unzip }:
> +
> +let
> +  inherit (stdenv.hostPlatform) system;
> +  pname = "clickup";
> +  name = "clickup-desktop";
> +  appname = "ClickUp";
> +  version = "2.0.23";

The sources are at

- `https://download.todesktop.com/210531zdwwjv8ke/ClickUp 3.1.2-arm64.dmg` for aarch64-darwin,
- `https://download.todesktop.com/210531zdwwjv8ke/ClickUp 3.1.2-x64.dmg` for x86_64-darwin,
- `https://download.todesktop.com/210531zdwwjv8ke/ClickUp-3.1.2.AppImage` (for x86_64-linux?)

It may also be possible to write an update script according to `https://download.todesktop.com/210531zdwwjv8ke/latest-linux.yml`, but this is of course optional.
