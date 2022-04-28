From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: remove supported, replace with flakeExposed
Date: Thu, 28 Apr 2022 17:38:15 +0000
Message-ID: <168316.rc861159650@nixpkgs.nixlore.dev>
In-Reply-To: <168316.rc856169067@nixpkgs.nixlore.dev>
References: <168316@nixpkgs.nixlore.dev> <168316.rc856169067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168316#discussion_r861159650
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/supported.nix b/lib/systems/supported.nix
> @@ -3,9 +3,14 @@
> [...]
>  rec {
> -  # List of systems that are built by Hydra.
> -  hydra = tier1 ++ tier2 ++ tier3 ++ [
> +  # List of systems that have a pure stdenv for native compilation available (in
> +  # contrast to “native” stdenvs that use impure libraries like x86_64-freebsd).
> +  # Musl based stdenvs are currently missing from this list.
> +  pureStdenvAvailable = tier1 ++ tier2 ++ tier3 ++ [
>      "aarch64-darwin"

I guess  we could call it `bootstrapToolsAvailable` if we want to be accurate?
