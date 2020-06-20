From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud19: init at 19.0.0
Date: Sat, 20 Jun 2020 09:04:45 +0000
Message-ID: <89427.rc443115256@nixpkgs.nixlore.dev>
In-Reply-To: <89427.patch.f326e5a35e82@nixpkgs.nixlore.dev>
References: <89427@nixpkgs.nixlore.dev> <89427.patch.f326e5a35e82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89427#discussion_r443115256
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -360,6 +370,8 @@ in {
>        };
>  
>        systemd.services = {
> +        phpfpm-nextcloud.restartTriggers = [ cfg.package ];

What about providing a bit of context?

```suggestion
        # When upgrading the Nextcloud package, Nextcloud can report errors such as 
        # "The files of the app [all apps in /var/lib/nextcloud/apps] were not replaced correctly"
        # Restarting phpfpm on Nextcloud package update fix these issues (but this is a workaround).
        phpfpm-nextcloud.restartTriggers = [ cfg.package ];
```
