From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Thu, 28 Dec 2023 19:15:50 +0000
Message-ID: <212430.rc1437842724@nixpkgs.nixlore.dev>
In-Reply-To: <212430.patch.dd8c96379f07@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev> <212430.patch.dd8c96379f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#discussion_r1437842724
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -608,30 +540,111 @@ in {
> [...]
> +              without a country code.
> +
> +              As an example, with `DE` set as the default phone region,
> +              the `+49` prefix can be omitted for phone numbers.
> +            '';
> +          };
> +          profile = {
> +            enable = mkEnableOption (lib.mdDoc "global profiles") // {

The option must be called `"profile.enabled"`. Nextcloud does not turn dotted option names into nested structures.
