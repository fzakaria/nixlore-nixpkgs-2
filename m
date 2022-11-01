From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option mediaAutoRemove
Date: Tue, 01 Nov 2022 21:47:20 +0000
Message-ID: <199040.rc1010933050@nixpkgs.nixlore.dev>
In-Reply-To: <199040.patch.dd272ce01f67@nixpkgs.nixlore.dev>
References: <199040@nixpkgs.nixlore.dev> <199040.patch.dd272ce01f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199040#discussion_r1010933050
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -575,6 +583,38 @@ in {
> [...]
> +      };
> +    };
> +
> +  systemd.timers.mastodon-media-prune = lib.mkIf cfg.mediaAutoRemove {
> +    description = "Mastodon media prune";
> +    wantedBy = [ "timers.target" ];
> +    timerConfig = {
> +      OnCalendar = "*-*-* 00:00:00"; # every day

```suggestion
      OnCalendar = "daily";
```

See `systemd.time(7)`
