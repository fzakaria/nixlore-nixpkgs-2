From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadd-notification-center: 2022-04-20 -> 2022-11-07 and build from source
Date: Wed, 26 Jan 2022 12:46:20 +0000
Message-ID: <156621.rc792600949@nixpkgs.nixlore.dev>
In-Reply-To: <156621.patch.c3853b4745ae@nixpkgs.nixlore.dev>
References: <156621@nixpkgs.nixlore.dev> <156621.patch.c3853b4745ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156621#discussion_r792600949
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/deadd-notification-center/default.nix b/pkgs/applications/misc/deadd-notification-center/default.nix
> @@ -1,62 +1,61 @@
> [...]
> -, libxml2
> -, fetchpatch
> -}:
> -stdenv.mkDerivation rec {
> +{ mkDerivation, haskellPackages, fetchFromGitHub, lib, writeText }:
> +
> +let
> +  systemd-service

~~It looks like upstream already provides a `systemd` user service: https://github.com/phuhl/linux_notification_center/blob/master/deadd-notification-center.service.in~~

~~You could use that instead.~~

Sorry... I just noticed it isn't a very good unit at all. And not even a user unit. Ignore me :flushed:
