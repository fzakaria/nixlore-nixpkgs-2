From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raft-canonical: 0.11.2 -> 0.16.0
Date: Fri, 20 Jan 2023 04:58:39 +0000
Message-ID: <210798.rc1082110641@nixpkgs.nixlore.dev>
In-Reply-To: <210798.patch.5c10d2c46218@nixpkgs.nixlore.dev>
References: <210798@nixpkgs.nixlore.dev> <210798.patch.5c10d2c46218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210798#discussion_r1082110641
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raft-canonical/default.nix b/pkgs/development/libraries/raft-canonical/default.nix
> @@ -2,26 +2,31 @@
> [...]
> +  # Error: child killed by signal 6 (Aborted)
>    postPatch = ''
> -    substituteInPlace test/integration/test_uv_tcp_connect.c --replace \
> -      "TEST(tcp_connect, closeDuringHandshake, setUp, tearDownDeps, 0, NULL)" \
> -      "TEST(tcp_connect, closeDuringHandshake, setUp, tearDownDeps, MUNIT_TEST_OPTION_TODO, NULL)"
> +    substituteInPlace test/unit/test_uv_fs.c --replace \
> +      "TEST(UvFsCheckDir, doesNotExist, DirSetUp, DirTearDown, 0, NULL)" \
> +      "TEST(UvFsCheckDir, doesNotExist, DirSetUp, DirTearDown, MUNIT_TEST_OPTION_TODO, NULL)"

This test only fails on x86_64 for me, but passes on aarch64. Which is unfortunate, because the test suite runs the test anyway on and fails if it passes!
