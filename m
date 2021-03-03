From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: makeWrapper buildInputs to nativeBuildInputs, makeWrapper: use proper shell when cross-compiling
Date: Wed, 03 Mar 2021 04:24:46 +0000
Message-ID: <112276.c789417866@nixpkgs.nixlore.dev>
In-Reply-To: <112276@nixpkgs.nixlore.dev>
References: <112276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112276#issuecomment-789417866
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
.../nixpkgs $ env -i nix-build -A pkgsCross.aarch64-multiplatform.python3Packages.libevdev
error: attribute 'runtimeShell' missing, at .../nixpkgs/pkgs/top-level/all-packages.nix:517:79
(use '--show-trace' to show detailed location information)
```

Reverting e8993319724901f132dd4ed997f5383c4a482940 fixes eval.

It seems to affect anything using `buildPythonPackage`.

This happens at the merge commit of this PR (c34b032ccb5cb1cf282ed141d7f60420879e2b42), on the current tip of nixos-unstable (0aeba64fb26e4defa0842a942757144659c6e29f), and at the tip of staging (d39fafe40933de071535f28084b8503bfa9204b8). Note that #114902 changes nothing to this issue.
