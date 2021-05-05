From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duplicity: enable to prevent backup from growing infinitely
Date: Wed, 05 May 2021 20:12:48 +0000
Message-ID: <120622.rc626866403@nixpkgs.nixlore.dev>
In-Reply-To: <120622.rc621867820@nixpkgs.nixlore.dev>
References: <120622@nixpkgs.nixlore.dev> <120622.rc621867820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120622#discussion_r626866403
X-GitHub-Login: symphorien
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

verbs don't take the same positional arguments: cleanup only takes the target, and incr takes both a source and a target, so there seems to be no way to provide such a unified interface.
