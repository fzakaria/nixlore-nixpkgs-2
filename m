From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Sun, 07 Mar 2021 01:22:43 +0000
Message-ID: <115121.c792144629@nixpkgs.nixlore.dev>
In-Reply-To: <115121@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#issuecomment-792144629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115121` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- xjadeo: log was empty

2 packages built:

- ardour
- harvid

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ardour:

An avoidable string conversion got detected: `    printf '#include "libs/ardour/ardour/revision.h"\nnamespace ARDOUR { const char* revision = "${version}"; const char* date = ""; }\n' > libs/ardour/revision.cc`
Please do not convert variables to a string without modifying them but use them directly instead.

warning: attribute-typo
A likely typo in `wafConfigureFlags` argument was found, did you mean `configureFlags`?

Near pkgs/applications/audio/ardour/default.nix:131:3:
```
    |
131 |   wafConfigureFlags = [
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/ardour/default.nix:186:5:
```
    |
186 |     license = licenses.gpl2;
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
warning: build-tools-in-build-inputs
makeWrapper is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/audio/ardour/default.nix:83:3:
```
   |
83 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
