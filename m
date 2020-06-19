From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix GCC cross compilation
Date: Fri, 19 Jun 2020 09:02:34 +0000
Message-ID: <91089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91089
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross compiling ghc, we end up with the sanitizer libraries in $lib,
however they still refer to  (in their rpaths in the so's).  Thus we
have a cycle  $lib -> $out -> $lib, and nix will complain.  I'm not sure
why they multi-output logic doesn't patchelf the rpaths, but it apparently
doesn't.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91089
base-commit: 612ef3438aff907113780374babb69a1bcfa08c6
