From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Fri, 21 Jul 2023 16:28:34 +0000
Message-ID: <212430.rc1270868243@nixpkgs.nixlore.dev>
In-Reply-To: <212430.patch.dd8c96379f07@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev> <212430.patch.dd8c96379f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#discussion_r1270868243
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -618,30 +547,101 @@ in {
> [...]
> +            type = types.listOf types.str;
> +            default = [];
> +            description = lib.mdDoc ''
> +              Trusted proxies, to provide if the nextcloud installation is being
> +              proxied to secure against e.g. spoofing.
> +            '';
> +          };
> +          overwriteProtocol = mkOption {

Have you checked whether this actually works?

The key we used here before is `overwriteprotocol` and in PHP array keys are case-sensitive.
