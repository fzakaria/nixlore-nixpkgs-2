From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Thu, 30 Jul 2020 12:25:29 +0000
Message-ID: <93584.rc462958525@nixpkgs.nixlore.dev>
In-Reply-To: <93584.rc462738115@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.rc462738115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r462958525
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -91,16 +91,6 @@ in {
>        '';
>      };
>  
> -    nginx.enable = mkOption {

Based on the current implementation, i think it would not be super hard to add support for non-nginx. We just need to add another config option to specify the user of the webserver used. This user will be added to the nextcloud group and phpfpm will be opened to that user.

I already had that implemented before but reverted it. I'm happy to re-revert ;).

The downside of it would be that it makes the module harder to understand for people and therefore harder to maintain i guess.
