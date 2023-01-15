From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dtv-scan-tables: check for spurious references in build result
Date: Sun, 15 Jan 2023 12:52:45 +0000
Message-ID: <210907.patch.4e1a99790c3a@nixpkgs.nixlore.dev>
In-Reply-To: <210907@nixpkgs.nixlore.dev>
References: <210907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210907/commits/4e1a99790c3a7d59d7d96cf7daefab1f609f8acd
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is pure data,
so it must not have any runtime dependencies.
---
 pkgs/data/misc/dtv-scan-tables/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/data/misc/dtv-scan-tables/default.nix b/pkgs/data/misc/dtv-scan-tables/default.nix
index 1761f36c36c2..4cbf43c144b2 100644
--- a/pkgs/data/misc/dtv-scan-tables/default.nix
+++ b/pkgs/data/misc/dtv-scan-tables/default.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
     "PREFIX=$(out)"
   ];
 
+  allowedReferences = [ ];
+
   meta = with lib; {
     description = "Digital TV scan tables";
     homepage = "https://github.com/tvheadend/dtv-scan-tables";
