From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixup of PR #240982
Date: Thu, 31 Aug 2023 21:00:13 +0000
Message-ID: <252597.rc1312223808@nixpkgs.nixlore.dev>
In-Reply-To: <252597.rc1312102827@nixpkgs.nixlore.dev>
References: <252597@nixpkgs.nixlore.dev> <252597.rc1312102827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252597#discussion_r1312223808
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jool.nix b/nixos/modules/services/networking/jool.nix
> @@ -64,157 +134,146 @@ in
> [...]
> +              }
> +            ];
> +
> +            pool4 = [
> +              # Port ranges for dynamic translation
> +              { protocol =  "TCP";  prefix = "192.0.2.16/32"; "port range" = "40001-65535"; }
> +              { protocol =  "UDP";  prefix = "192.0.2.16/32"; "port range" = "40001-65535"; }
> +              { protocol = "ICMP";  prefix = "192.0.2.16/32"; "port range" = "40001-65535"; }

Uhm, I could try something with `types.strMatching`, but this looks like an upstream bug. I think it should either be parsed as a range of produce an error.
