From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncterm: Cherry-pick upstream fixes for `pthread_yield` errors
Date: Mon, 22 Jan 2024 19:20:58 +0000
Message-ID: <254739.rc1462304826@nixpkgs.nixlore.dev>
In-Reply-To: <254739.patch.98312f525b38@nixpkgs.nixlore.dev>
References: <254739@nixpkgs.nixlore.dev> <254739.patch.98312f525b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254739#discussion_r1462304826
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/syncterm/default.nix b/pkgs/applications/terminal-emulators/syncterm/default.nix
> @@ -8,7 +8,15 @@ stdenv.mkDerivation rec {
> [...]
>      sha256 = "19m76bisipp1h3bc8mbq83b851rx3lbysxb0azpbr5nbqr2f8xyi";
>    };
> -  sourceRoot = "${pname}-${version}/src/syncterm";
> +
> +  patches = [
> +    # Cherry-picks from the upstream Synchronet tree, removing calls to `pthread_yield`.
> +    # See upstream issue: https://gitlab.synchro.net/main/sbbs/-/issues/299
> +    ./0001-deprecate-pthread-yield-851627df.patch

This one applies cleanly, so it would be good to `fetchpatch` it.  The other one does not, so it's fine to include that patch in Nixpkgs.
