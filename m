From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Thu, 17 Dec 2020 20:43:22 +0000
Message-ID: <97023.rc545391290@nixpkgs.nixlore.dev>
In-Reply-To: <97023.rc545247342@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev> <97023.rc545247342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#discussion_r545391290
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -116,6 +129,75 @@ rec {
> [...]
> +              };
> +
> +              options.check = mkOption {
> +                description = ''
> +                  The condition that must succeed in order for this check to be
> +                  successful and not trigger a warning or error.
> +                '';
> +                default = false;

`readOnly` sounds good. If people wanted to change a `check` condition, they should rather disable the one they don't want and define a new one instead (with a potentially better message). If the need for read-write later arises we could still remove it though.
