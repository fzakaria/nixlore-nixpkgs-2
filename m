From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 22:35:42 +0000
Message-ID: <224881.rc1257557601@nixpkgs.nixlore.dev>
In-Reply-To: <224881.rc1257503354@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.rc1257503354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257557601
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,344 @@
> [...]
> +            escapeSQL = builtins.replaceStrings [ "'" ] [ "''" ];
> +          in
> +          ''
> +            set -euo pipefail
> +            pihole=${cfg.pihole}/bin/pihole
> +
> +            # If the database doesn't exist, it needs to be created with gravity.sh
> +            if [ ! -f ${cfg.stateDirectory}/gravity.db ]; then

Sure, can I ask why `-e` is preferable? Because `-f` is more restrictive?
