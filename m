From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] container2wasm: add changelog to meta
Date: Mon, 02 Oct 2023 20:31:16 +0000
Message-ID: <258651.patch.5d67dd663ece@nixpkgs.nixlore.dev>
In-Reply-To: <258651@nixpkgs.nixlore.dev>
References: <258651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258651/commits/5d67dd663eceb96e0823ccdf6c1ae9b705c2a469
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/container2wasm/default.nix           | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/container2wasm/default.nix b/pkgs/development/tools/container2wasm/default.nix
index e1be70173251..3db73325b46b 100644
--- a/pkgs/development/tools/container2wasm/default.nix
+++ b/pkgs/development/tools/container2wasm/default.nix
@@ -10,21 +10,27 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "ktock";
     repo = "container2wasm";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-m8pO7xkYjwvDoDreOPuiKNavFWcHn8Fy+F/eArBWRPM=";
   };
 
   vendorHash = "sha256-BiQzNXEZ7O+Xb2SQKYVQRMtm/fSmr+PD+RBLpCywkyQ=";
 
-  ldflags = [ "-s" "-w" ];
+  ldflags = [
+    "-s"
+    "-w"
+  ];
 
-  subPackages = [ "cmd/c2w" ];
+  subPackages = [
+    "cmd/c2w"
+  ];
 
-  meta = {
+  meta = with lib; {
     description = "Container to WASM converter";
     homepage = "https://github.com/ktock/container2wasm";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    changelog = "https://github.com/ktock/container2wasm/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ dit7ya ];
     mainProgram = "c2w";
   };
 }
