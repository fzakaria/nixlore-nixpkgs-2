From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duplicity: enable to prevent backup from growing infinitely
Date: Wed, 05 May 2021 20:54:58 +0000
Message-ID: <120622.rc626890789@nixpkgs.nixlore.dev>
In-Reply-To: <120622.rc621867820@nixpkgs.nixlore.dev>
References: <120622@nixpkgs.nixlore.dev> <120622.rc621867820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120622#discussion_r626890789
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

OK. We could add the source only for verbs that need it, but on the other hand the only verbs that make sense in a timer are:
- full
- incr
- remove-older-than
- remove-all-but-n-full
- remove-all-inc-of-but-n-full

so if you add an option for remove-all-inc-of-but-n-full we're covered.
(full is incr --full-if-older-than 0, probably.)

What do you think?
