From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reduce size of cudnn closure incurred by `propagatedBuildInputs`?
Date: Wed, 13 Oct 2021 12:58:34 +0000
Message-ID: <141496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141496
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `cudnn` library uses about `1.5GB` disk space and it has `cudatoolkit` [in](https://github.com/NixOS/nixpkgs/blob/eb3a3725e43f7d9b3408555e18a7ecacf07148f0/pkgs/development/libraries/science/math/cudnn/generic.nix#L68) `propagatedBuildInputs` which is another `3 GB` or so. However, the `cudatoolkit` package has a `lib` output which only requires a couple of megabytes of storage.

Would it be possible to reduce the size of the closure of `cudnn` by using `lib.getLib cudatoolkit` as the propagated build input or does this break something else?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141496
