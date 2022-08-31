From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gemstash: init module
Date: Wed, 31 Aug 2022 01:58:43 +0000
Message-ID: <186076.rc959072148@nixpkgs.nixlore.dev>
In-Reply-To: <186076.patch.70073985ae85@nixpkgs.nixlore.dev>
References: <186076@nixpkgs.nixlore.dev> <186076.patch.70073985ae85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186076#discussion_r959072148
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/gemstash.nix b/nixos/modules/services/development/gemstash.nix
> @@ -0,0 +1,94 @@
> [...]
> +          base_path = mkOption {
> +            type = types.path;
> +            default = "/var/lib/gemstash";
> +            description = "Path to store the gem files and the sqlite database. If left unchanged, the directory will be created.";
> +          };
> +          bind = mkOption {
> +            type = types.str;
> +            default = "tcp://0.0.0.0:9292";

Do we want `services.gemstash.openFirewall` as an option that defaults to `false`?
