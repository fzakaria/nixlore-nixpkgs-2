From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: skip system() test when not in a sandbox
Date: Thu, 23 Feb 2023 19:54:49 +0000
Message-ID: <216342.rc1116182742@nixpkgs.nixlore.dev>
In-Reply-To: <216342.rc1115231542@nixpkgs.nixlore.dev>
References: <216342@nixpkgs.nixlore.dev> <216342.rc1115231542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216342#discussion_r1116182742
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -32,6 +32,14 @@ else stdenv.mkDerivation rec {
> [...]
>  
> +    ENABLE_TEST_SYSTEM=1
> +    if [ "$(cat /proc/self/uid_map)" = "         0          0 4294967295" ]; then
> +      echo "Boot namespace detected! Disabling tests that use system()."
> +      echo "The system() relies on /bin/sh which may not be compatible with nixpkgs's"
> +      echo "glibc, so we can't test this without the sandboxing isolation."
> +      ENABLE_TEST_SYSTEM=0
> +    fi

The checkPhase isn't run for cross builds. Moving this check to the `checkPhase` is not a bad idea.
