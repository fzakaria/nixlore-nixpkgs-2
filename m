From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: remove toplevel `system` attr
Date: Sun, 24 Oct 2021 20:31:04 +0000
Message-ID: <142616.rc735166604@nixpkgs.nixlore.dev>
In-Reply-To: <142616.rc735131068@nixpkgs.nixlore.dev>
References: <142616@nixpkgs.nixlore.dev> <142616.rc735131068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142616#discussion_r735166604
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/adguardhome/default.nix b/pkgs/servers/adguardhome/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, fetchzip, system ? stdenv.targetPlatform }:
> +{ lib, stdenv, fetchurl, fetchzip, system ? stdenv.targetPlatform.system }:

Heh, I kept the `?` default for "backward compatibility" but target is likely incorrect anyway. And I honestly doubt anyone anyone is overriding `system` here so the suggestion sounds good.
