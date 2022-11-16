From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/security/wrappers: fix for #98863
Date: Wed, 16 Nov 2022 19:15:03 +0000
Message-ID: <201536.rc1024413278@nixpkgs.nixlore.dev>
In-Reply-To: <201536.patch.c01df3508556@nixpkgs.nixlore.dev>
References: <201536@nixpkgs.nixlore.dev> <201536.patch.c01df3508556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201536#discussion_r1024413278
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -92,7 +90,7 @@ let
>      }:
>      ''
>        cp ${securityWrapper}/bin/security-wrapper "$wrapperDir/${program}"

What do you think of `nix-setuid-wrapper` as a name for the executable? And then prefix all the error messages in the program with it, so it's clear that they come from this pretty unique name if they are issued.
