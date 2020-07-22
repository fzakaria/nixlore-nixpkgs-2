From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Wed, 22 Jul 2020 05:57:05 +0000
Message-ID: <93584.rc458551923@nixpkgs.nixlore.dev>
In-Reply-To: <93584.rc458405107@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.rc458405107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r458551923
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -71,6 +73,19 @@ in {
> [...]
>        relatedPackages = [ "nextcloud17" "nextcloud18" "nextcloud19" ];
>      };
> +    user = mkOption {
> +      type = types.str;
> +      default = "nextcloud";
> +      description = "User of the nextcloud service";
> +    };
> +    group = mkOption {

Sounds like a good idea. The files created by nextcloud seem to be `g+r`, so this shouldn't be an issue.
