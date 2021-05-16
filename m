From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duplicity: enable to prevent backup from growing infinitely
Date: Sun, 16 May 2021 17:59:27 +0000
Message-ID: <120622.rc633119579@nixpkgs.nixlore.dev>
In-Reply-To: <120622.patch.41c7fa448fbc@nixpkgs.nixlore.dev>
References: <120622@nixpkgs.nixlore.dev> <120622.patch.41c7fa448fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120622#discussion_r633119579
X-GitHub-Login: OlivierMarty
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

--full-if-older-than could be passed only to duplicity incr/full, like --include and --exlude are.
