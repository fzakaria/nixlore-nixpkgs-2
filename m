From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thermald: 2.2 -> 2.3
Date: Thu, 10 Sep 2020 11:31:58 +0000
Message-ID: <97469.rc486264911@nixpkgs.nixlore.dev>
In-Reply-To: <97469.rc486224756@nixpkgs.nixlore.dev>
References: <97469@nixpkgs.nixlore.dev> <97469.rc486224756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97469#discussion_r486264911
X-GitHub-Login: Emantor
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

Two reasons for not enabling this by default:
1. Thermald doesn't enable it by default, so we shouldn't either to not surprise existing users with new behavior
2. There are some existing platforms where the adaptive doesn't work correctly, so enabling this should be a user decision, see https://github.com/intel/thermal_daemon/issues?q=is%3Aissue+is%3Aopen+adaptive, in case of issues the user can easily rollback this config option.
