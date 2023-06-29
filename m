From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Thu, 29 Jun 2023 15:08:10 +0000
Message-ID: <238777.rc1246755899@nixpkgs.nixlore.dev>
In-Reply-To: <238777.rc1246404291@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.rc1246404291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1246755899
X-GitHub-Login: ORichterSec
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

This configuration turns most (meson-build-) options on by default. My reasoning here is, that the only other sensible way would be to turn off all options (except lines 15-16 and 26-27 as we mandate that only one of each is true due to the assertion in lines 30-31) and let have the user configure esdm by themselves.
And considering your questions @SuperSandro2000. I think there is no single option in there, which the user shall not be able to configure.
Having these options and making them configurable for the user makes sense to me.
