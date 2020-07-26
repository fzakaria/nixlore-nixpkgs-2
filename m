From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Sun, 26 Jul 2020 03:29:27 +0000
Message-ID: <93584.rc460472699@nixpkgs.nixlore.dev>
In-Reply-To: <93584.rc458405107@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.rc458405107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r460472699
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

I wonder how to best change the user/group of nextcloud without breaking existing installations. It would require a one time service run as root which changes the ownership. And I would need to have some state file to save that this setup has been completed.
Alternatively I could leave the default user.group to be nginx if `system.stateVersion <= 20.03`, but i don't really like that approach.
