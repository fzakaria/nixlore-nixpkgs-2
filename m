From: "Yuriy Taraday" <yorik.sar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v8: Mark as broken on Darwin
Date: Fri, 13 May 2022 23:51:57 +0000
Message-ID: <172943.patch.fc63c104fec9@nixpkgs.nixlore.dev>
In-Reply-To: <172943@nixpkgs.nixlore.dev>
References: <172943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172943/commits/fc63c104fec9de4807202d63c0fae94dbcbbf384
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue is tracked in https://github.com/NixOS/nixpkgs/issues/158076.
---
 pkgs/development/libraries/v8/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/v8/default.nix b/pkgs/development/libraries/v8/default.nix
index 1d2911c1313f..2b56d2e5dcf8 100644
--- a/pkgs/development/libraries/v8/default.nix
+++ b/pkgs/development/libraries/v8/default.nix
@@ -165,5 +165,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ cstrahan proglodyte matthewbauer ];
     platforms = platforms.unix;
     license = licenses.bsd3;
+    # Fails to build on Darwin, see https://github.com/NixOS/nixpkgs/issues/158076
+    broken = stdenv.isDarwin;
   };
 }
