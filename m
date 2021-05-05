From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duplicity: enable to prevent backup from growing infinitely
Date: Wed, 05 May 2021 20:55:09 +0000
Message-ID: <120622.rc626890880@nixpkgs.nixlore.dev>
In-Reply-To: <120622.rc625550888@nixpkgs.nixlore.dev>
References: <120622@nixpkgs.nixlore.dev> <120622.rc625550888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120622#discussion_r626890880
X-GitHub-Login: OlivierMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
> @@ -100,20 +122,24 @@ in
> [...]
> -                          ++ concatMap (p: [ "--include" p ]) cfg.include
> -                          ++ concatMap (p: [ "--exclude" p ]) cfg.exclude
> -                          ++ cfg.extraFlags
> -            )}
> +        script =
> +          let
> +            target = escapeShellArg cfg.targetUrl;
> +            extra = escapeShellArgs ([ "--archive-dir" stateDirectory ] ++ cfg.extraFlags);

True. Feel free to ignore, I don't decide.
But it's confusing between extra an extraFlags. It's not extra, it's all flags. Or options.
