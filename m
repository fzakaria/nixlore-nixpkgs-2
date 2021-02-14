From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: update service configuration
Date: Sun, 14 Feb 2021 19:43:40 +0000
Message-ID: <113031.rc575854928@nixpkgs.nixlore.dev>
In-Reply-To: <113031.rc575854489@nixpkgs.nixlore.dev>
References: <113031@nixpkgs.nixlore.dev> <113031.rc575854489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113031#discussion_r575854928
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -553,13 +553,18 @@ in {
>            isSystemUser = true;
>            home = cfg.package;
>            inherit (cfg) group;
> +          uid = config.ids.uids.mastodon;

Since we only have a limited number of static uid/gids we only allocate those for services that could potentially have a lot of files that would need to be chowned in case the uid/gid ever would change.
