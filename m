From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] writeTextFile: only accept boolean `executable` overrides
Date: Tue, 30 May 2023 14:50:05 +0000
Message-ID: <235001.rc1210403702@nixpkgs.nixlore.dev>
In-Reply-To: <235001.patch.0ea25b090644@nixpkgs.nixlore.dev>
References: <235001@nixpkgs.nixlore.dev> <235001.patch.0ea25b090644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235001#discussion_r1210403702
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -154,13 +154,11 @@ rec {
> [...]
> -
> -        if [ -n "$executable" ]; then
> -          chmod +x "$target"
> -        fi
> -
> +      '' + lib.optionalString executable ''
> +        chmod +x "$target"
> +      '' + ''

I think we can leave this be and avoid a rebuild. Otherwise, we might as well remove `executable` from the `inherit`, but the `checkPhase` might depend on it.
