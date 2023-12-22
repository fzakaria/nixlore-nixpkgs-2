From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: fix credentialsFile injection
Date: Fri, 22 Dec 2023 12:28:52 +0000
Message-ID: <235388.rc1435016202@nixpkgs.nixlore.dev>
In-Reply-To: <235388.patch.d9ba8294990e@nixpkgs.nixlore.dev>
References: <235388@nixpkgs.nixlore.dev> <235388.patch.d9ba8294990e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235388#discussion_r1435016202
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -264,13 +264,27 @@ in
> [...]
> +          ${escapeShellArg cfg.settings.incomplete-dir}
>          '' + optionalString cfg.settings.watch-dir-enabled ''
> -        install -d -m '${cfg.downloadDirPermissions}' -o '${cfg.user}' -g '${cfg.group}' '${cfg.settings.watch-dir}'
> +        install -d \
> +          -m ${escapeShellArg cfg.downloadDirPermissions} \
> +          -o ${escapeShellArg cfg.user} \
> +          -g ${escapeShellArg cfg.group} \
> +          ${escapeShellArg cfg.settings.watch-dir}

Could we separate formatting changes such as this to a separate commit? It'd make it easier to review this PR.
