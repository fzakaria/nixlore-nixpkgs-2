From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Tue, 27 Jun 2023 10:32:51 +0000
Message-ID: <238777.rc1243520664@nixpkgs.nixlore.dev>
In-Reply-To: <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1243520664
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm/default.nix b/pkgs/os-specific/linux/esdm/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +, selinux ? false # meson build option for selinux support
> +, drng_hash_drbg ? true  # meson build option for setting the default drng callback
> +, drng_chacha20 ? false # meson build option for setting the default drng callback
> +, ais2031 ? true # meson build option for setting the seeding strategy to be compliant with AIS 20/31
> +, linux-devfiles ? true # meson build option to enable linux /dev/random and /dev/urandom support
> +, linux-getrandom ? true # meson build option to enable linux getrandom support
> +, es_jitterRng ? true # meson build option to enable support for the entropy source: jitter rng
> +, es_cpu ? true # meson build option to enable support for the entropy source: cpu-based entropy

"meson build option" is a little redundant.

```suggestion
, es_cpu ? true # enable support for the entropy source: cpu-based entropy
```
