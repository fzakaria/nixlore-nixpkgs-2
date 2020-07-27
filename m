From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Mon, 27 Jul 2020 05:53:35 +0000
Message-ID: <93584.rc460660978@nixpkgs.nixlore.dev>
In-Reply-To: <93584.rc458405107@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.rc458405107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r460660978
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

Forget about it. Since it looks like the user will still be `nextcloud`, only the group needs to be changed from `nginx` to `nextcloud` which is easy to do in the current setup. Also no state needs to be stored.
