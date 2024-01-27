From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move objectstore options into settings
Date: Sat, 27 Jan 2024 10:51:37 +0000
Message-ID: <245352.rc1468441380@nixpkgs.nixlore.dev>
In-Reply-To: <245352.patch.d4c1fd9c8fa5@nixpkgs.nixlore.dev>
References: <245352@nixpkgs.nixlore.dev> <245352.patch.d4c1fd9c8fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245352#discussion_r1468441380
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -618,30 +438,205 @@ in {
> [...]
> +              key = mkOption {
> +                type = types.str;
> +                example = "EJ39ITYZEUH5BGWDRUFY";
> +                description = lib.mdDoc ''
> +                  The access key for the S3 bucket.
> +                '';
> +              };
> +              secretFile = mkOption {

This won't work, the config expects the secret verbatim afaics.
