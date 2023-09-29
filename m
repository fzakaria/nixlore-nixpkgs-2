From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init module
Date: Fri, 29 Sep 2023 19:15:09 +0000
Message-ID: <258012.rc1341718678@nixpkgs.nixlore.dev>
In-Reply-To: <258012.patch.2b4340438182@nixpkgs.nixlore.dev>
References: <258012@nixpkgs.nixlore.dev> <258012.patch.2b4340438182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258012#discussion_r1341718678
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,90 @@
> [...]
> +      };
> +    };
> +
> +    users.users = mkIf (cfg.user == "audiobookshelf") {
> +      audiobookshelf = {
> +        isSystemUser = true;
> +        group = cfg.group;
> +        home = "/var/lib/${cfg.dataDir}";

Maybe you want to add `createHome = true;`? I'm not sure it's necessary, though.
