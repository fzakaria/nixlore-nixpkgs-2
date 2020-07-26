From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Sun, 26 Jul 2020 07:29:59 +0000
Message-ID: <93584.rc460491612@nixpkgs.nixlore.dev>
In-Reply-To: <93584.rc458401226@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.rc458401226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r460491612
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -71,6 +73,19 @@ in {
>        description = "Which package to use for the Nextcloud instance.";
>        relatedPackages = [ "nextcloud17" "nextcloud18" "nextcloud19" ];
>      };
> +    user = mkOption {

Actually the user doesn't really need to be configurable. Sharing the group with other services which need to access the same files should be sufficient. So I will revert this change.
