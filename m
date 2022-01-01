From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: init at 2.2
Date: Sat, 01 Jan 2022 02:08:23 +0000
Message-ID: <153014.rc777073542@nixpkgs.nixlore.dev>
In-Reply-To: <153014.patch.5f8f72c10c43@nixpkgs.nixlore.dev>
References: <153014@nixpkgs.nixlore.dev> <153014.patch.5f8f72c10c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153014#discussion_r777073542
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=${if debug then "Debug" else "Release"}"
> +    "-DKLEE_RUNTIME_BUILD_TYPE=${if debug then "Debug" else "Release"}"
> +
> +    # FIXME: Appears to be broken, similar to this issue. Unclear how to fix it.
> +    # https://github.com/google/googletest/issues/2157
> +    "-DENABLE_UNIT_TESTS=OFF"

Put a message out to their mailing list about this issue. The system tests work, that's what matters
