From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 3.71.16
Date: Sat, 15 Jul 2023 00:24:05 +0000
Message-ID: <241992.rc1264257556@nixpkgs.nixlore.dev>
In-Reply-To: <241992.patch.f88c7b0f71c0@nixpkgs.nixlore.dev>
References: <241992@nixpkgs.nixlore.dev> <241992.patch.f88c7b0f71c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241992#discussion_r1264257556
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/beeper/default.nix b/pkgs/applications/networking/instant-messengers/beeper/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, mkDerivation, fetchurl, appimageTools, imagemagick, libsecret, ... }:
> +let
> +  pname = "beeper";
> +  version = "3.64.5";
> +  src = fetchurl {
> +    url = "https://download.beeper.com/linux/appImage/x64";

This url is not stable. It always is the latest public release. It will result in nondeterministic builds.
