From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compressFirmwareXz: preserve meta attributes
Date: Sun, 25 Jun 2023 07:06:17 +0000
Message-ID: <239658.rc1241065206@nixpkgs.nixlore.dev>
In-Reply-To: <239658.patch.4124eb7bd56f@nixpkgs.nixlore.dev>
References: <239658@nixpkgs.nixlore.dev> <239658.patch.4124eb7bd56f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239658#discussion_r1241065206
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/compress-firmware-xz.nix b/pkgs/build-support/kernel/compress-firmware-xz.nix
> @@ -1,8 +1,8 @@
> -{ runCommand }:
> +{ runCommand, lib }:
>  
>  firmware:
>  
> -runCommand "${firmware.name}-xz" {} ''
> +(runCommand "${firmware.name}-xz" {} ''

Shouldn't it go in the attrset here?  That's what that `runCommand` argument is there for!
