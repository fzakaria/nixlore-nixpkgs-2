From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: remove supported, replace with flakeExposed
Date: Tue, 17 May 2022 12:47:01 +0000
Message-ID: <168316.rc874768477@nixpkgs.nixlore.dev>
In-Reply-To: <168316.rc856169067@nixpkgs.nixlore.dev>
References: <168316@nixpkgs.nixlore.dev> <168316.rc856169067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168316#discussion_r874768477
X-GitHub-Login: zimbatm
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

I'm sorry for the bikeshedding on this simple thing.

Given that the list of systems that the flake is using is not externally-extensible, I think it makes sense to include any system that has a chance to work. If the user is on some esoteric platform and runs `nix run nixpkgs#something`, as long as there is a `something` that would work, even after a lot of recompilation, then that system should be included. This is related to but independent from whenever the stdenv is pure or not?
