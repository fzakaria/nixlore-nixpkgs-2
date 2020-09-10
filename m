From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thermald: 2.2 -> 2.3
Date: Thu, 10 Sep 2020 10:14:45 +0000
Message-ID: <97469.rc486224756@nixpkgs.nixlore.dev>
In-Reply-To: <97469.patch.0aaa5addfb8a@nixpkgs.nixlore.dev>
References: <97469@nixpkgs.nixlore.dev> <97469.patch.0aaa5addfb8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97469#discussion_r486224756
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/thermald.nix b/nixos/modules/services/hardware/thermald.nix
> @@ -23,6 +23,15 @@ in {
> [...]
>        };
> +
> +      adaptive = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Whether to enable adaptive mode, only working on kernel versions greater than 5.8.
> +          Thermald will detect this itself, safe to enable on kernel versions below 5.8.

Should this be enabled by default, if it's safe even if not supported by the kernel?
