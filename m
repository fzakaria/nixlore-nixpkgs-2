From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [Reverted] Module-builtin assertions, disabling assertions and submodule assertions
Date: Thu, 17 Dec 2020 16:58:00 +0000
Message-ID: <97023.rc545247342@nixpkgs.nixlore.dev>
In-Reply-To: <97023.patch.a6a70d14a9f7@nixpkgs.nixlore.dev>
References: <97023@nixpkgs.nixlore.dev> <97023.patch.a6a70d14a9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97023#discussion_r545247342
X-GitHub-Login: roberth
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

This should probably not have a default because it should be set where it is defined.

I don't think we should have partial definitions where the `check` part is in a `mkIf` either. The whole check should be inside the `mkIf`.

`readOnly = true` is also worth considering, although `types.str` without merge seems to kind of catch multiple definitions.
