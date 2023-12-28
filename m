From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Thu, 28 Dec 2023 19:11:37 +0000
Message-ID: <212430.rc1437841174@nixpkgs.nixlore.dev>
In-Reply-To: <212430.patch.dd8c96379f07@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev> <212430.patch.dd8c96379f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#discussion_r1437841174
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -608,30 +540,111 @@ in {
> [...]
> +              Force Nextcloud to always use HTTP or HTTPS i.e. for link generation.
> +              Nextcloud uses the currently used protocol by default, but when
> +              behind a reverse-proxy, it may use `http` for everything although
> +              Nextcloud may be served via HTTPS.
> +            '';
> +          };
> +          default_phone_region = mkOption {
> +            default = "";

Why is the default not `null` anymore? If that doesn't work with nextcloud, the type shouldn't be `nullOr` anymore.
Also, does an empty string actually work? I'd prefeer to just use the upstream default here.
