From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Thu, 30 Jul 2020 20:48:13 +0000
Message-ID: <93584.rc463262106@nixpkgs.nixlore.dev>
In-Reply-To: <93584.rc462738115@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.rc462738115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r463262106
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -91,16 +91,6 @@ in {
>        '';
>      };
>  
> -    nginx.enable = mkOption {

> The downside of it would be that it makes the module harder to understand for people and therefore harder to maintain i guess.

I think I mentioned this in a different thread already, but I might be wrong: I'm rather strongly against supporting multiple reverse-proxies for the exact reasons you gave, even more complexity (and thus more work for the maintainers - including me).

I think that your PR is actually a great solution: we have `nginx` as default (as most of the services here do), but admins now have the freedom to opt-out  of it and use an alternative.
