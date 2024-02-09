From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Fri, 09 Feb 2024 18:04:58 +0000
Message-ID: <245155.rc1484648878@nixpkgs.nixlore.dev>
In-Reply-To: <245155.patch.bdc9b4bbf3e5@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.patch.bdc9b4bbf3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r1484648878
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -41,14 +41,12 @@ in
> [...]
>        "dbname"
>        "dbuser"
> -      "dbpassFile"
>        "dbhost"
> -      "dbport"
>        "dbtableprefix"
>      ] (
>        opt: options.services.nextcloud.config.${opt} // {

AFAIU this only works because of `mkRenamedOptionModule`, correct?
This seems wrong to me because removing `mkRenamedOptionModule` and friends shouldn't need additional fixes.

Haven't checked if that's sufficient by switching this to `settings`, though I doubt it. If not, I'm wondering if we should just duplicate these options and use as description something like "same as nextcloud option" (with a proper link and better wording though).
