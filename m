From: "Ruud van Asseldonk" <dev@veniogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchCargoTarball: make it work with sandbox
Date: Sat, 08 Jan 2022 18:20:28 +0000
Message-ID: <154030.patch.f16b714fb18d@nixpkgs.nixlore.dev>
In-Reply-To: <154030@nixpkgs.nixlore.dev>
References: <154030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154030/commits/f16b714fb18d82644cf90abad48b43fbf1723532
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The call to `tar -z` in fetchCargoTarball causes `tar` to execve
`/bin/sh -c gzip`. But with sandboxing enabled, this results in a ENOENT
no such file or directory error on `/bin/sh`. We can work around this by
not letting `tar` call `gzip`, but calling it ourselves without the
intermediate `/bin/sh` step, and then it does work with the sandbox.

Fixes #153774.
---
 pkgs/build-support/rust/fetch-cargo-tarball/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
index d36200aa5f90..1bfafe51d1b5 100644
--- a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
+++ b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
@@ -72,10 +72,13 @@ in stdenv.mkDerivation ({
   '';
 
   # Build a reproducible tar, per instructions at https://reproducible-builds.org/docs/archives/
+  # Note: rather than calling `tar -czf` and having `tar` call `gzip`, we call
+  # `gzip` manually, because `tar` tries to call it through `/bin/sh -c gzip`,
+  # and `/bin/sh` may not be available with sandboxing enabled.
   installPhase = ''
     tar --owner=0 --group=0 --numeric-owner --format=gnu \
         --sort=name --mtime="@$SOURCE_DATE_EPOCH" \
-        -czf $out $name
+        -c $name | gzip > $out
   '';
 
   inherit (hash_) outputHashAlgo outputHash;
