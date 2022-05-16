From: "Matt Huszagh" <huszaghmatt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] surelog: run unit tests
Date: Mon, 16 May 2022 04:46:19 +0000
Message-ID: <173225.patch.6626bf243ca7@nixpkgs.nixlore.dev>
In-Reply-To: <173225@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225/commits/6626bf243ca7ea72edd66af2cf5bc58f76c14682
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/surelog/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
index f6eeee62aabf..79cd135139e1 100644
--- a/pkgs/applications/science/logic/surelog/default.nix
+++ b/pkgs/applications/science/logic/surelog/default.nix
@@ -34,6 +34,14 @@ stdenv.mkDerivation rec {
     ]))
   ];
 
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    make -j $NIX_BUILD_CORES UnitTests
+    ctest --output-on-failure
+    runHook postCheck
+  '';
+
   postInstall = ''
     mv $out/lib/surelog/* $out/lib/
     rm -rf $out/lib/surelog
