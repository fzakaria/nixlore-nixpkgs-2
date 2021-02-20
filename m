From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysmbc: 1.0.21 -> 1.0.23
Date: Sat, 20 Feb 2021 15:31:42 +0000
Message-ID: <113683.c782698997@nixpkgs.nixlore.dev>
In-Reply-To: <113683@nixpkgs.nixlore.dev>
References: <113683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113683#issuecomment-782698997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113683` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- python37Packages.pysmbc
- python38Packages.pysmbc
- python39Packages.pysmbc
- system-config-printer

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

system-config-printer:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/system-config-printer/default.nix:88:5:
```
   |
88 |     license = lib.licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/misc/system-config-printer/default.nix:85:3:
```
   |
85 |   meta = {
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
gobject-introspection is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/misc/system-config-printer/default.nix:42:3:
```
   |
42 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/misc/system-config-printer/default.nix:28:5:
```
   |
28 |     ./detect_serverbindir.patch
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
