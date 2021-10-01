From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: make home world-readable
Date: Fri, 01 Oct 2021 14:30:17 +0000
Message-ID: <112639.rc720297933@nixpkgs.nixlore.dev>
In-Reply-To: <112639.rc665329608@nixpkgs.nixlore.dev>
References: <112639@nixpkgs.nixlore.dev> <112639.rc665329608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112639#discussion_r720297933
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -482,7 +482,7 @@ in {
>            before = [ "phpfpm-nextcloud.service" ];
>            path = [ occ ];
>            script = ''
> -            chmod og+x ${cfg.home}
> +            install -m750 --owner nextcloud --group nextloud -d ${cfg.home}

I don't really understand it either. I mean yeah, the commit message should be changed.

Also, if `nextcloud-setup.service` isn't restarted, users-groups.pl still resets the mode of `${cfg.home}`, correct?
