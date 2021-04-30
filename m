From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: set umask for secret creation
Date: Fri, 30 Apr 2021 18:14:26 +0000
Message-ID: <121299.rc624072845@nixpkgs.nixlore.dev>
In-Reply-To: <121299.rc624063618@nixpkgs.nixlore.dev>
References: <121299@nixpkgs.nixlore.dev> <121299.rc624063618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121299#discussion_r624072845
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -477,6 +477,7 @@ in
>        in ''
>          # copy custom configuration and generate a random secret key if needed
>          ${optionalString (cfg.useWizard == false) ''
> +          umask 027

AFAIU the only file creation operations only happen within this block, so unless I'm missing something right now, this shouldn't be needed.
