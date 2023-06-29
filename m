From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Thu, 29 Jun 2023 09:51:15 +0000
Message-ID: <238777.rc1246404291@nixpkgs.nixlore.dev>
In-Reply-To: <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1246404291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm/default.nix b/pkgs/os-specific/linux/esdm/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +, es_jitterRng ? true # enable support for the entropy source: jitter rng
> +, es_cpu ? true # enable support for the entropy source: cpu-based entropy
> +, es_kernel ? true # enable support for the entropy source: kernel-based entropy
> +, es_irq ? true # enable support for the entropy source: interrupt-based entropy
> +, es_sched ? true # enable support for the entropy source: scheduler-based entropy
> +, es_hwrand ? true # enable support for the entropy source: /dev/hwrng
> +, hash_sha512 ? false # set the conditioning hash: SHA2-512
> +, hash_sha3_512 ? true # set the conditioning hash: SHA3-512

It is good that we have the comments now but do we truly need this or can just set defaults which people are not expected to change? Are there some flags which you definitely want to have turned on all the time? We could just enable them without an option.
