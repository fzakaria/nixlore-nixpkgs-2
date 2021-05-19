From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duplicity: enable to prevent backup from growing infinitely
Date: Wed, 19 May 2021 19:49:24 +0000
Message-ID: <120622.rc635538690@nixpkgs.nixlore.dev>
In-Reply-To: <120622.rc633119579@nixpkgs.nixlore.dev>
References: <120622@nixpkgs.nixlore.dev> <120622.rc633119579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120622#discussion_r635538690
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
> @@ -99,18 +147,25 @@ in {
> [...]
> -                cfg.root
> -                cfg.targetUrl
> -                "--archive-dir" stateDirectory
> -              ]
> +        script =
> +          let
> +            target = escapeShellArg cfg.targetUrl;
> +            extra = escapeShellArgs ([ "--archive-dir" stateDirectory ] ++ (lib.optionals (cfg.fullIfOlderThan != "never" && cfg.fullIfOlderThan != "always") [ "--full-if-older-than" cfg.fullIfOlderThan ]) ++ cfg.extraFlags);

done
