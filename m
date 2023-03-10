From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add cabal-paths patch for ghc 9.2.x
Date: Fri, 10 Mar 2023 20:01:11 +0000
Message-ID: <216857.rc1132823594@nixpkgs.nixlore.dev>
In-Reply-To: <216857.patch.34e7e3453b6e@nixpkgs.nixlore.dev>
References: <216857@nixpkgs.nixlore.dev> <216857.patch.34e7e3453b6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216857#discussion_r1132823594
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/Cabal-3.6-paths-fix-cycle-aarch64-darwin.patch b/pkgs/development/compilers/ghc/Cabal-3.6-paths-fix-cycle-aarch64-darwin.patch
> @@ -0,0 +1,989 @@
> [...]
> +
> ++    shouldEmit :: String -> Bool
> +     shouldEmit name =
> +       case lookup name dirs of
> +         Just b -> b
> +         Nothing -> error "panic! BUG in Cabal Paths_ patch for aarch64-darwin, report this at https://github.com/nixos/nixpkgs/issues"
> +
> ++    -- This is a comma separated list of all functions that have been emitted.

This comment should say "omitted", right?
