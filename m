From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.nixpkgs-check-by-name: Make tests thread safe
Date: Sat, 23 Sep 2023 18:12:01 +0000
Message-ID: <256913.rc1335050633@nixpkgs.nixlore.dev>
In-Reply-To: <256913.patch.9efc0c0991bc@nixpkgs.nixlore.dev>
References: <256913@nixpkgs.nixlore.dev> <256913.patch.9efc0c0991bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256913#discussion_r1335050633
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/default.nix b/pkgs/test/nixpkgs-check-by-name/default.nix
> @@ -25,14 +25,7 @@ let
>          export NIX_LOG_DIR=$TEST_ROOT/var/log/nix
>          export NIX_STATE_DIR=$TEST_ROOT/var/nix
>          export NIX_STORE_DIR=$TEST_ROOT/store
> -
> -        # Ensure that even if tests run in parallel, we don't get an error
> -        # We'd run into https://github.com/NixOS/nix/issues/2706 unless the store is initialised first
> -        nix-store --init

Shouldn't this still be necessary though? Nix shouldn't be affected by temp-env
