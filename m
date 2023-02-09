From: "Alberto Berti" <alberto@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/graphics/rawtherapee/default.nix
Date: Thu, 09 Feb 2023 14:43:59 +0000
Message-ID: <215516.patch.0298db4bbd60@nixpkgs.nixlore.dev>
In-Reply-To: <215516@nixpkgs.nixlore.dev>
References: <215516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215516/commits/0298db4bbd60ea4b1c83b7113f7acb80fdbe4d5d
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Atemu <atemu.main@gmail.com>
---
 pkgs/applications/graphics/rawtherapee/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
index a5527cf7fec0..2a3675f079ee 100644
--- a/pkgs/applications/graphics/rawtherapee/default.nix
+++ b/pkgs/applications/graphics/rawtherapee/default.nix
@@ -16,7 +16,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkg-config wrapGAppsHook ];
 
-  patches = []
+  # Disable upstream-enforced bundling on macOS.
+  patches = lib.optionals stdenv.isDarwin [
+    ./do-not-bundle.patch
+  ];
   # Disable upstream-enforced bundling on macOS.
   ++ lib.optionals stdenv.isDarwin [ ./do-not-bundle.patch ];
 
