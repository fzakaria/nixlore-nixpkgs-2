From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.warn: Add NIX_ABORT_ON_WARN for call traces
Date: Wed, 06 Oct 2021 20:08:04 +0000
Message-ID: <140763.rc723638278@nixpkgs.nixlore.dev>
In-Reply-To: <140763.rc723422259@nixpkgs.nixlore.dev>
References: <140763@nixpkgs.nixlore.dev> <140763.rc723422259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140763#discussion_r723638278
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -303,7 +303,25 @@ rec {
> [...]
> +
> +    To get a call stack trace and abort evaluation, set the environment variable
> +    `NIX_ABORT_ON_WARN=true` and set the Nix options `--option pure-eval false --show-trace`
> +
> +    Type: string -> a -> a
> +  */
> +  warn =
> +    if (lib.types.enum ["1" "true" "yes"]).check (builtins.getEnv "NIX_ABORT_ON_WARN")

Fair enough.
