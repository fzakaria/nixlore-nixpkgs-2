From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sat, 13 Aug 2022 19:57:58 +0000
Message-ID: <186484.rc945184392@nixpkgs.nixlore.dev>
In-Reply-To: <186484.patch.b294a3e2ddfc@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev> <186484.patch.b294a3e2ddfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#discussion_r945184392
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
> @@ -29,11 +29,12 @@ with lib.systems.doubles; lib.runTests {
>    testfreebsd = mseteq freebsd [ "i686-freebsd" "x86_64-freebsd" ];
>    testgenode = mseteq genode [ "aarch64-genode" "i686-genode" "x86_64-genode" ];
>    testredox = mseteq redox [ "x86_64-redox" ];
> +  testserenity = mseteq serenity [ "i686-serenity" ];

Your description says the x86_64 target is supported but the tests and other files here only mention the i686 target. Do the configs work for x86_64-serenity as well? Given the script that calls the Superbuild CMakeLists.txt, It probably does, but I saw hard coded references to `i686` in file paths in other places of the PR
