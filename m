From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: init at 2.2
Date: Wed, 05 Jan 2022 12:56:54 +0000
Message-ID: <153014.rc778797365@nixpkgs.nixlore.dev>
In-Reply-To: <153014.patch.5f8f72c10c43@nixpkgs.nixlore.dev>
References: <153014@nixpkgs.nixlore.dev> <153014.patch.5f8f72c10c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153014#discussion_r778797365
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    "-DENABLE_SYSTEM_TESTS=ON"
> +    "-DGTEST_SRC_DIR=${gtest.src}"
> +    "-DGTEST_INCLUDE_DIR=${gtest.src}/googletest/include"
> +    "-DENABLE_POSIX_RUNTIME=ON"
> +  ];
> +
> +  patchPhase = ''
> +    patchShebangs .

Do this in a `prePatch` hook instead of overriding the whole patch phase
