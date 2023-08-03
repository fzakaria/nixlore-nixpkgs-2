From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Simplify hibernate test
Date: Thu, 03 Aug 2023 12:02:16 +0000
Message-ID: <246084.rc1283103751@nixpkgs.nixlore.dev>
In-Reply-To: <246084.patch.7a3730f90153@nixpkgs.nixlore.dev>
References: <246084@nixpkgs.nixlore.dev> <246084.patch.7a3730f90153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246084#discussion_r1283103751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -597,6 +597,11 @@ in
>        # drop-in in /etc, it does apply.
>        overrideStrategy = "asDropin";
>      };
> +    systemd.services."systemd-mkswap@" = {

Shouldn't this be conditional on swapDevices?
