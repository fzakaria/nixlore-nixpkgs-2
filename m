From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncterm: Cherry-pick upstream fixes for `pthread_yield` errors
Date: Sat, 02 Dec 2023 14:38:16 +0000
Message-ID: <254739.rc1412809105@nixpkgs.nixlore.dev>
In-Reply-To: <254739.rc1412797884@nixpkgs.nixlore.dev>
References: <254739@nixpkgs.nixlore.dev> <254739.rc1412797884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254739#discussion_r1412809105
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/syncterm/default.nix b/pkgs/applications/terminal-emulators/syncterm/default.nix
> @@ -8,7 +8,15 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  patches = [
> +    # Cherry-picks from the upstream Synchronet tree, removing calls to `pthread_yield`.
> +    # See upstream issue: https://gitlab.synchro.net/main/sbbs/-/issues/299
> +    ./0001-deprecate-pthread-yield-851627df.patch
> +    ./0002-use-sched-yield-53264f2b.patch
> +  ];
> +  # We can't use sourceRoot, as the cherry-picked patches apply to files outside of it.

If it can, I couldn't figure out how - any ideas?
