From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: set umask for secret creation
Date: Fri, 30 Apr 2021 18:52:47 +0000
Message-ID: <121299.rc624113029@nixpkgs.nixlore.dev>
In-Reply-To: <121299.rc624063618@nixpkgs.nixlore.dev>
References: <121299@nixpkgs.nixlore.dev> <121299.rc624063618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121299#discussion_r624113029
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -477,6 +477,7 @@ in
>        in ''
>          # copy custom configuration and generate a random secret key if needed
>          ${optionalString (cfg.useWizard == false) ''
> +          umask 027

That will cause problems though if another file creation has to be added at a later point.
