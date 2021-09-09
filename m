From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erofs-utils: 1.2.1 -> 1.3
Date: Thu, 09 Sep 2021 10:38:17 +0000
Message-ID: <137172.c915969404@nixpkgs.nixlore.dev>
In-Reply-To: <137172@nixpkgs.nixlore.dev>
References: <137172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137172#issuecomment-915969404
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137172` at 46da1e10 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- erofs-utils

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

autoreconfHook is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/erofs-utils/default.nix:15:3:
```
   |
15 |   buildInputs = [ autoreconfHook pkg-config fuse libuuid lz4 ];
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/erofs-utils/default.nix:15:3:
```
   |
15 |   buildInputs = [ autoreconfHook pkg-config fuse libuuid lz4 ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/erofs-utils/default.nix:21:5:
```
   |
21 |     license = with licenses; [ gpl2 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 137172` at 46da1e10 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- erofs-utils
