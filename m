From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: Add support for non-x86 platforms
Date: Sat, 26 Sep 2020 23:15:46 +0000
Message-ID: <98618.rc495504933@nixpkgs.nixlore.dev>
In-Reply-To: <98618.rc494569907@nixpkgs.nixlore.dev>
References: <98618@nixpkgs.nixlore.dev> <98618.rc494569907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98618#discussion_r495504933
X-GitHub-Login: lovesegfault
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

Understood, approved!
