From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speed up application startup by using `ld.so.cache`
Date: Wed, 21 Dec 2022 09:28:00 +0000
Message-ID: <207061.rc1054166374@nixpkgs.nixlore.dev>
In-Reply-To: <207061.patch.ee79e4bc7d62@nixpkgs.nixlore.dev>
References: <207061@nixpkgs.nixlore.dev> <207061.patch.ee79e4bc7d62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207061#discussion_r1054166374
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -71,7 +71,8 @@ let
>        ../../build-support/setup-hooks/reproducible-builds.sh
>        ../../build-support/setup-hooks/set-source-date-epoch-to-latest.sh
>        ../../build-support/setup-hooks/strip.sh
> -    ] ++ lib.optionals hasCC [ cc ];
> +    ] ++ lib.optionals hostPlatform.isLinux [ ../../build-support/setup-hooks/generate-ld-cache.sh ]

hostPlatform.isLinux is no specific enough, for example pkgsMusl doesn't have a ldconfig. Maybe `hostPlatform.isLinux && hostPlatform.isGnu`?

```
generating LD cache for ELF executables in /nix/store/bgm2nivmwfa94pw6xlial071z9
0vv5pg-nano-7.1
found lib: /nix/store/62hdd7jfmj90wrwl6dp94hj6xzl9cgvq-ncurses-6.3-p20220507/lib
/libncursesw.so.6
found lib: /nix/store/mpgmlwjdd9g61w92q5d9g8y7r66fp8j6-musl-1.2.3/lib/ld-musl-x8
6_64.so.1
found lib dirs: /nix/store/62hdd7jfmj90wrwl6dp94hj6xzl9cgvq-ncurses-6.3-p2022050
7/lib /nix/store/mpgmlwjdd9g61w92q5d9g8y7r66fp8j6-musl-1.2.3/lib
/nix/store/6j095nxqj7qylwbbp4m00kb640gca06x-generate-ld-cache.sh: line 41: ldcon
fig: command not found
failed to generate LD cache
```
(nix-build -A pkgsMusl.nano)
