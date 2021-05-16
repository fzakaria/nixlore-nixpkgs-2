From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duplicity: enable to prevent backup from growing infinitely
Date: Sun, 16 May 2021 17:59:44 +0000
Message-ID: <120622.rc633119597@nixpkgs.nixlore.dev>
In-Reply-To: <120622.rc621867820@nixpkgs.nixlore.dev>
References: <120622@nixpkgs.nixlore.dev> <120622.rc621867820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120622#discussion_r633119597
X-GitHub-Login: OlivierMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
> @@ -99,18 +122,24 @@ in {
> [...]
> +          let
> +            target = escapeShellArg cfg.targetUrl;
> +            extra = escapeShellArgs ([ "--archive-dir" stateDirectory ] ++ cfg.extraFlags);
> +            dup = "${pkgs.duplicity}/bin/duplicity";
> +          in
> +          ''
> +            set -x
> +            ${dup} cleanup ${target} --force ${extra}

This looks nice!
