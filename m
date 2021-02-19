From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pragha: init at 1.3.4
Date: Fri, 19 Feb 2021 18:12:13 +0000
Message-ID: <113356.c782246659@nixpkgs.nixlore.dev>
In-Reply-To: <113356@nixpkgs.nixlore.dev>
References: <113356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113356#issuecomment-782246659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113356` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- pragha

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

pragha:

A likely typo in `CPPFLAGS` argument was found, did you mean `CFLAGS` or `CXXFLAGS`?

Near pkgs/applications/audio/pragha/default.nix:90:3:
```
   |
90 |   CPPFLAGS = [ "-DHAVE_PARANOIA_NEW_INCLUDES" ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
desktop-file-utils is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/pragha/default.nix:61:3:
```
   |
61 |   buildInputs = with gst_all_1; [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
Unused argument: `which`.
Near pkgs/applications/audio/pragha/default.nix:14:3:
```
   |
14 | , which
   |   ^
```
