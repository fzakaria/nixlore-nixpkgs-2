From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Wed, 08 Mar 2023 07:05:01 +0000
Message-ID: <217249.rc1129042400@nixpkgs.nixlore.dev>
In-Reply-To: <217249.rc1126043572@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev> <217249.rc1126043572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1129042400
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd-simple.nix b/nixos/tests/systemd-initrd-simple.nix
> @@ -7,7 +7,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
>        emergencyAccess = true;
>      };
>      fileSystems = lib.mkVMOverride {
> -      "/".autoResize = true;
> +      "/".autoResize = lib.mkForce true;

Subsequently fixed in NixOS/nixpkgs#219716, so I have dropped the last commit.
