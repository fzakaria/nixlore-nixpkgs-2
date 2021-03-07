From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadaver: Fix building with current openssl
Date: Sun, 07 Mar 2021 13:04:27 +0000
Message-ID: <115329.c792275950@nixpkgs.nixlore.dev>
In-Reply-To: <115329@nixpkgs.nixlore.dev>
References: <115329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115329#issuecomment-792275950
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115329` at fefb459e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cadaver <https://gist.github.com/c0a089eef54ea5874b506de9ae82872f>

  4 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/networking/cadaver/default.nix:22:3:
```
   |
22 |   buildInputs = [ neon pkg-config readline zlib];
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/cadaver/default.nix:12:5:
```
   |
12 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/cadaver/default.nix:17:5:
```
   |
17 |     ./configure.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/cadaver/default.nix:28:5:
```
   |
28 |     license     = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 115329` at fefb459e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cadaver <https://gist.github.com/0917006775ec0bbbe015284ae6755503>

  4 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/networking/cadaver/default.nix:22:3:
```
   |
22 |   buildInputs = [ neon pkg-config readline zlib];
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/cadaver/default.nix:12:5:
```
   |
12 |     (fetchpatch {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/cadaver/default.nix:17:5:
```
   |
17 |     ./configure.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/cadaver/default.nix:28:5:
```
   |
28 |     license     = licenses.gpl2;
   |     ^
```
