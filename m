From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Wed, 21 Jun 2023 16:16:07 +0000
Message-ID: <238777.rc1237264148@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1235597150@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1235597150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1237264148
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +        assertions = lib.lists.singleton {
> +          assertion = (linux_6_3 || cfg.kernelEnable) == true;
> +          message = "Expected kernel-version >= 6.3. got kernel-version:${kernelVersion}";
> +        };
> +
> +        #patch kernel (works for kernel version 6.3)
> +        boot.kernelPatches = [ ]

The block is now moved and the check is also changed in commit: 1f5bc3d821bf1d1d80b654a2eb29080335f7d6be.
