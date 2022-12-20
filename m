From: "tavi-vi" <tavi-vi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.tinc: Add all generated /etc/ files to reloadTriggers
Date: Tue, 20 Dec 2022 02:21:22 +0000
Message-ID: <206939.rc1052810427@nixpkgs.nixlore.dev>
In-Reply-To: <206939.rc1052758099@nixpkgs.nixlore.dev>
References: <206939@nixpkgs.nixlore.dev> <206939.rc1052758099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206939#discussion_r1052810427
X-GitHub-Login: tavi-vi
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

Oh, I didn't realize that, thank you
