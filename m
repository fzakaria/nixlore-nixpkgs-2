From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option mediaAutoRemove
Date: Fri, 04 Nov 2022 13:26:54 +0000
Message-ID: <199040.rc1014019853@nixpkgs.nixlore.dev>
In-Reply-To: <199040.patch.dd272ce01f67@nixpkgs.nixlore.dev>
References: <199040@nixpkgs.nixlore.dev> <199040.patch.dd272ce01f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199040#discussion_r1014019853
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -585,6 +618,32 @@ in {
> [...]
> +          ${cfg.package}/bin/tootctl media remove --days=${olderThanDays}
> +          ${cfg.package}/bin/tootctl preview_cards remove --days=${olderThanDays}
> +        '';
> +        EnvironmentFile = "/var/lib/mastodon/.secrets_env";
> +      } // cfgService;
> +    };
> +
> +    systemd.timers.mastodon-media-prune = lib.mkIf cfg.mediaAutoRemove.enable {

```suggestion
    systemd.timers.mastodon-media-auto-remove = lib.mkIf cfg.mediaAutoRemove.enable {
```
