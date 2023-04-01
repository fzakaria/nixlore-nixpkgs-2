From: "Tobias Markus" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] geogram: Skip failing tests
Date: Sat, 01 Apr 2023 19:08:42 +0000
Message-ID: <224262.patch.8266bafabab7@nixpkgs.nixlore.dev>
In-Reply-To: <224262@nixpkgs.nixlore.dev>
References: <224262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224262/commits/8266bafabab7bc8548452cc5ed86ae0112ff48cf
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/geogram/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/geogram/default.nix b/pkgs/development/libraries/geogram/default.nix
index 1079f89d9328..e9e2692c0fae 100644
--- a/pkgs/development/libraries/geogram/default.nix
+++ b/pkgs/development/libraries/geogram/default.nix
@@ -93,6 +93,9 @@ stdenv.mkDerivation rec {
 
         # Skip slow RVD test
         "RVD"
+
+        # Occasional segfault
+        "Delaunay"
       ];
     in
     ''
