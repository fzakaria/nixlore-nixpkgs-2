From: "linsui" <linsui@inbox.lv>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] importCargoLock: fix git dep config file
Date: Tue, 20 Jun 2023 18:48:49 +0000
Message-ID: <238797.patch.a42c3d412956@nixpkgs.nixlore.dev>
In-Reply-To: <238797@nixpkgs.nixlore.dev>
References: <238797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238797/commits/a42c3d412956793714eea8edc098c37f640544bb
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The branch/rev/tag should be included in the cargo config source key. There can be more than one dep from the same git repo.
---
 pkgs/build-support/rust/import-cargo-lock.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index f4daf3540531..c17b0e41cca8 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -201,7 +201,7 @@ let
 
         # Set up configuration for the vendor directory.
         cat > $out/.cargo-config <<EOF
-        [source."${gitParts.url}"]
+        [source."${gitParts.url}${lib.optionalString (gitParts ? type) "?${gitParts.type}=${gitParts.value}"}"]
         git = "${gitParts.url}"
         ${lib.optionalString (gitParts ? type) "${gitParts.type} = \"${gitParts.value}\""}
         replace-with = "vendored-sources"
