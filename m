From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 26 Oct 2023 06:54:02 +0000
Message-ID: <258558.rc1372670048@nixpkgs.nixlore.dev>
In-Reply-To: <258558.rc1372482761@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev> <258558.rc1372482761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1372670048
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/c2FmZQ-server.nix b/nixos/modules/services/web-apps/c2FmZQ-server.nix
> @@ -0,0 +1,138 @@
> [...]
> +          address = mkOption {
> +            internal = true;
> +            type = types.str;
> +            default = "${cfg.bindIP}:${toString cfg.port}";
> +          };
> +
> +          database = mkOption {
> +            type = types.str;

Doesn't work because `%S/c2FmZQ-server/data` is not a valid path.
