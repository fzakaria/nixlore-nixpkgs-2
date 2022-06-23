From: "monyarm" <monyarm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] importCargoLock: Fix build failure caused by duplicate dependency in Cargo.toml
Date: Thu, 23 Jun 2022 11:37:42 +0000
Message-ID: <178714.patch.7f78306461e2@nixpkgs.nixlore.dev>
In-Reply-To: <178714@nixpkgs.nixlore.dev>
References: <178714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178714/commits/7f78306461e2f7b0054137fed7e72546790304b3
X-GitHub-Login: monyarm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes issue caused when a Cargo.toml contains the same dependency multiple times. In such a scenario the build would fail, since it couldn't link the file due to a permission issue.
---
 pkgs/build-support/rust/import-cargo-lock.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index e571c01f95c5..a721466bd501 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -195,7 +195,10 @@ let
 
     for crate in ${toString depCrates}; do
       # Link the crate directory, removing the output path hash from the destination.
-      ln -s "$crate" $out/$(basename "$crate" | cut -c 34-)
+      # Check to make sure directory doesn't already exist when symlinking
+      if [ ! -L "$out/$(basename "$crate" | cut -c 34-)" ]; then
+        ln -s "$crate" "$out/$(basename "$crate" | cut -c 34-)"
+      fi
 
       if [ -e "$crate/.cargo-config" ]; then
         key=$(sed 's/\[source\."\(.*\)"\]/\1/; t; d' < "$crate/.cargo-config")
