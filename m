From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Tue, 20 Jun 2023 17:35:56 +0000
Message-ID: <238777.rc1235597150@nixpkgs.nixlore.dev>
In-Reply-To: <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1235597150
X-GitHub-Login: nikstur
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

Are the kernel patches required to use the kernel module? Just judging from the options, this block should be in the block below (starting on line 81), then you only need to check that the kernel version is correct.
