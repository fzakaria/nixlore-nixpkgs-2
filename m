From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: Add support for non-x86 platforms
Date: Thu, 24 Sep 2020 19:53:38 +0000
Message-ID: <98618.rc494573556@nixpkgs.nixlore.dev>
In-Reply-To: <98618.rc494569907@nixpkgs.nixlore.dev>
References: <98618@nixpkgs.nixlore.dev> <98618.rc494569907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98618#discussion_r494573556
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
> @@ -87,8 +87,8 @@
>          smartmontools
>          systemd
>          utillinux
> -        x86_energy_perf_policy
>        ] ++ lib.optional enableRDW networkmanager
> +        ++ lib.optional (lib.any (lib.meta.platformMatch stdenv.hostPlatform) x86_energy_perf_policy.meta.platforms) x86_energy_perf_policy

My intention was to say that if the current platform matches any of the platforms supported by `x86_energy_perf_policy`, then include it, otherwise don't. So I guess `lib.any` is there because there are multiple platforms in `x86_energy_perf_policy.meta.platforms`.
