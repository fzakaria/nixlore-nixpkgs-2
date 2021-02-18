From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_11: 11.0.1 -> 11.1.0
Date: Thu, 18 Feb 2021 21:21:18 +0000
Message-ID: <110631.c781642786@nixpkgs.nixlore.dev>
In-Reply-To: <110631@nixpkgs.nixlore.dev>
References: <110631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110631#issuecomment-781642786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110631` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- git
- nixUnstable

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

git:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/version-management/git-and-tools/git/default.nix:339:5:
```
    |
339 |     license = lib.licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/version-management/git-and-tools/git/default.nix:73:3:
```
   |
73 |   buildInputs = [curl openssl zlib expat cpio makeWrapper libiconv]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
perl is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/version-management/git-and-tools/git/default.nix:73:3:
```
   |
73 |   buildInputs = [curl openssl zlib expat cpio makeWrapper libiconv]
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Unused argument: `fetchpatch`.
Near pkgs/applications/version-management/git-and-tools/git/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
nixUnstable:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:66:17:
```
   |
66 |                 ./aws-sdk-cpp-TransferManager-ContentEncoding.patch
   |                 ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/package-management/nix/default.nix:203:16:
```
    |
203 |     patches = [(
    |                ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
