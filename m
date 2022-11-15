From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timeloop: init at unstable-2022-10-28 and accelergy: init at unstable-2022-05-03
Date: Tue, 15 Nov 2022 23:32:05 +0000
Message-ID: <199078.rc1023358035@nixpkgs.nixlore.dev>
In-Reply-To: <199078.patch.8a23ce4e6928@nixpkgs.nixlore.dev>
References: <199078@nixpkgs.nixlore.dev> <199078.patch.8a23ce4e6928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199078#discussion_r1023358035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/computer-architecture/timeloop/default.nix b/pkgs/applications/science/computer-architecture/timeloop/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    substituteInPlace ./src/SConscript --replace ", '-flto'" ""
> +
> +    #static builds on mac fail as no static libcrt is provided by apple
> +    #see https://stackoverflow.com/questions/3801011/ld-library-not-found-for-lcrt0-o-on-osx-10-6-with-gcc-clang-static-flag
> +    substituteInPlace ./src/SConscript --replace "'-static-libgcc', " ""
> +    substituteInPlace ./src/SConscript --replace "'-static-libstdc++', " ""
> +    substituteInPlace ./src/SConscript --replace "'-Wl,--whole-archive', '-static', " ""
> +    substituteInPlace ./src/SConscript --replace ", '-Wl,--no-whole-archive'" ""

```suggestion
    # static builds on mac fail as no static libcrt is provided by apple
    # see https://stackoverflow.com/questions/3801011/ld-library-not-found-for-lcrt0-o-on-osx-10-6-with-gcc-clang-static-flag
    substituteInPlace ./src/SConscript \
      --replace "'-static-libgcc', " "" \
      --replace "'-static-libstdc++', " "" \
      --replace "'-Wl,--whole-archive', '-static', " "" \
      --replace ", '-Wl,--no-whole-archive'" ""
```
