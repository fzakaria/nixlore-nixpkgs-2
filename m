From: "Gaelan Steele" <gbs@canishe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] liburing: use patch from commit instead of PR
Date: Tue, 11 Jan 2022 02:52:04 +0000
Message-ID: <154393.patch.ece19566e550@nixpkgs.nixlore.dev>
In-Reply-To: <154393@nixpkgs.nixlore.dev>
References: <154393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154393/commits/ece19566e5504c8a66ad7d658f171c8c10c47c95
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
---
 pkgs/development/libraries/liburing/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/liburing/default.nix b/pkgs/development/libraries/liburing/default.nix
index 16fadb151bd4..678fd0b3f734 100644
--- a/pkgs/development/libraries/liburing/default.nix
+++ b/pkgs/development/libraries/liburing/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
   # upstream releases an update
   patches = lib.optional stdenv.isAarch32 [
     (fetchpatch {
-      url = "https://patch-diff.githubusercontent.com/raw/axboe/liburing/pull/433.patch";
+      url = "https://github.com/axboe/liburing/commit/e75a6cfa085fc9b5dbf5140fc1efb5a07b6b829e.diff";
       sha256 = "sha256-qQEQXYm5mkws2klLxwuuoPSPRkpP1s6tuylAAEp7+9E=";
     })
   ];
