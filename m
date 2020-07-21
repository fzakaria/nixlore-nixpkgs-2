From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Tue, 21 Jul 2020 21:41:18 +0000
Message-ID: <93584.rc458405107@nixpkgs.nixlore.dev>
In-Reply-To: <93584.patch.128dbb31cca3@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.patch.128dbb31cca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r458405107
X-GitHub-Login: aanderse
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

Another possibility here would be to keep running `nextcloud` services (including `php-fpm`) as a non web server user (like the current `nextcloud` user) and instead add the `nextcloud` group to your web servers `extraGroups` option, like so:
```
mkIf cfg.nginx.enable {
  users.users.nginx.extraGroups = [ cfg.group ]; # in other words "nextcloud"
}
```

The reason for this is that the `nginx` user (and group) likely has access to very sensitive files, such as certificates. If `nginx` can read `nextcloud` files (which you want) that is much less of a risk than having `nextcloud` able to read `nginx` files - a serious security concern. This obviously requires that your `nextcloud` files are `g+r`.
