From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Tue, 04 Apr 2023 14:29:01 +0000
Message-ID: <207194.rc1157344728@nixpkgs.nixlore.dev>
In-Reply-To: <207194.rc1148685212@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.rc1148685212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1157344728
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
> @@ -0,0 +1,472 @@
> [...]
> +        description = lib.mdDoc ''
> +          Max upload size in megabytes.
> +        '';
> +      };
> +
> +      poolConfig = mkOption {
> +        type = with types; attrsOf (oneOf [ int str bool ]);
> +        default = {

Actually, this is done this way for e.g. Nextcloud, I will move it to a mkDefault-style options
