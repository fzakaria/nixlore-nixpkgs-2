From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinelerra: unbreak the build (make compatible with gcc10)
Date: Wed, 10 Feb 2021 21:28:47 +0000
Message-ID: <112680.c777048256@nixpkgs.nixlore.dev>
In-Reply-To: <112680@nixpkgs.nixlore.dev>
References: <112680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112680#issuecomment-777048256
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112680` at 39494b2f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cinelerra <https://gist.github.com/5c66bbd1e622698f4d82b45c190a995b>

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/video/cinelerra/default.nix:38:3:
```
   |
38 |   buildInputs =
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/video/cinelerra/default.nix:20:5:
```
   |
20 |     (fetchpatch {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/cinelerra/default.nix:56:5:
```
   |
56 |     license = lib.licenses.gpl2;
   |     ^
```
