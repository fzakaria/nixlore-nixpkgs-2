From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.tinc: Add all generated /etc/ files to reloadTriggers
Date: Tue, 20 Dec 2022 00:42:42 +0000
Message-ID: <206939.rc1052758099@nixpkgs.nixlore.dev>
In-Reply-To: <206939.patch.705392e011ec@nixpkgs.nixlore.dev>
References: <206939@nixpkgs.nixlore.dev> <206939.patch.705392e011ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206939#discussion_r1052758099
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
> @@ -349,91 +349,93 @@ in
> [...]
> +
> +      systemd.services = flip mapAttrs' cfg.networks (network: data: nameValuePair
> +        ("tinc.${network}")
> +        ({
> +          description = "Tinc Daemon - ${network}";
> +          wantedBy = [ "multi-user.target" ];
> +          path = [ data.package ];
> +          reloadTriggers = [ (builtins.toJSON etcConfig) ];

Won't work with tinc 1.0, see `ExecReload` below. I was suggesting using a similar conditional to set `reloadTriggers` on `> 1.1pre` and `restartTriggers` otherwise, but this isn't terribly important anyway.
