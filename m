From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: remove supported, replace with flakeExposed
Date: Fri, 22 Apr 2022 12:19:24 +0000
Message-ID: <168316.rc856174146@nixpkgs.nixlore.dev>
In-Reply-To: <168316.rc856169067@nixpkgs.nixlore.dev>
References: <168316@nixpkgs.nixlore.dev> <168316.rc856169067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168316#discussion_r856174146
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

Well at least we have bootstrap-tools there and build e.g. `libSystem` purely, but I think some things are impure, yes.
