From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Fri, 07 Jul 2023 12:35:47 +0000
Message-ID: <241528.rc1255758169@nixpkgs.nixlore.dev>
In-Reply-To: <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1255758169
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,136 @@
> [...]
> +        "direnv/direnvrc".text = ''
> +          #Load nix-direnv
> +          source ${pkgs.nix-direnv}/share/nix-direnv/direnvrc
> +
> +          #Load direnvrcExtra
> +          ${cfg.direnvrcExtra}
> +
> +          #Load ~/.direnvrc if present

This is a bit confusing. Maybe something like this? 
```diff
- #Load ~/.direnvrc if present
+ #Load user-configuration if present (~/.direnvrc or ~/.config/direnv/direnvrc)
```
