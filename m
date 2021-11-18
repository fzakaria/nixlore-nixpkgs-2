From: "KyleOndy" <KyleOndy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nzbget: add declarative configuration
Date: Thu, 18 Nov 2021 00:12:59 +0000
Message-ID: <134252.rc751782979@nixpkgs.nixlore.dev>
In-Reply-To: <134252.rc689649299@nixpkgs.nixlore.dev>
References: <134252@nixpkgs.nixlore.dev> <134252.rc689649299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134252#discussion_r751782979
X-GitHub-Login: KyleOndy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -64,10 +96,27 @@ in
> [...]
>        ];
> -      preStart = ''
> +      preStart = if cfg.declarativeConfig == null then ''
>          if [ ! -f ${configFile} ]; then
>            ${pkgs.coreutils}/bin/install -m 0700 ${pkg}/share/nzbget/nzbget.conf ${configFile}
>          fi
> +      '' else ''
> +        set -u

I am currently trying to fully declare my nzbget config and store my secrets with SOPs. The soution @aanderse proposed above setting `/var/lib/nzbget/nzbget.conf` would work great for me. I can store my few sensitive values in a text file, and declare the rest via the `settings` option.

However, it appears [the `config` option was removed in `5b76046db38124ef8cf06dad4dce9e0765ad8ff5`.](https://github.com/NixOS/nixpkgs/commit/5b76046db38124ef8cf06dad4dce9e0765ad8ff5#diff-c3dc41382e07d8dca09bfd95714681909e53d277d6226dec72c0dfbf2d04d399L46-L50).

Would it be reasonable to reintroduce that option? I'd be happy to put in the PR for it if so.
