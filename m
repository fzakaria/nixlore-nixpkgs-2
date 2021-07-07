From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: make home world-readable
Date: Wed, 07 Jul 2021 12:38:06 +0000
Message-ID: <112639.rc665329608@nixpkgs.nixlore.dev>
In-Reply-To: <112639.patch.d02b3819aa36@nixpkgs.nixlore.dev>
References: <112639@nixpkgs.nixlore.dev> <112639.patch.d02b3819aa36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112639#discussion_r665329608
X-GitHub-Login: lheckemann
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

```suggestion
            install -m750 --owner nextcloud --group nextcloud -d ${cfg.home}
```
(typo "nextloud")
Also, this doesn't actually make the home world-readable, but group-readable? I think it makes sense to do so, but the commit message is misleading.
