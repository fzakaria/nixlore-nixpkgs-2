From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: admit newlines in secret key
Date: Wed, 09 Mar 2022 13:48:19 +0000
Message-ID: <163383.rc822665203@nixpkgs.nixlore.dev>
In-Reply-To: <163383.rc822362062@nixpkgs.nixlore.dev>
References: <163383@nixpkgs.nixlore.dev> <163383.rc822362062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163383#discussion_r822665203
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -962,8 +965,8 @@ in
>                '') onion.authorizedClients ++
>                optional (onion.secretKey != null) ''
>                  install -d -o tor -g tor -m 0700 ${escapeShellArg onion.path}
> -                key="$(cut -f1 -d: ${escapeShellArg onion.secretKey})"

how about this solution (using `-s`) ?
