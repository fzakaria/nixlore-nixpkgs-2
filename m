From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gollum: add options for user and group of gollum process
Date: Sun, 04 Dec 2022 17:17:31 +0000
Message-ID: <203621.rc1039003330@nixpkgs.nixlore.dev>
In-Reply-To: <203621.patch.05885a166b4e@nixpkgs.nixlore.dev>
References: <203621@nixpkgs.nixlore.dev> <203621.patch.05885a166b4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203621#discussion_r1039003330
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
> @@ -91,18 +91,32 @@ in
> [...]
> +        description = "Gollum user";
> +        createHome = false;
> +        isSystemUser = true;
> +      };
>      };
>  
> -    users.groups.gollum = { };
> +    users.groups = mkIf (cfg.group == "gollum") { gollum = { }; };

formatting: `users.groups.gollum = mkIf (cfg.group == "gollum") { };`
