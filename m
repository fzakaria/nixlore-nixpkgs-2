From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] routedns: 0.1.5 -> 0.1.20
Date: Mon, 01 May 2023 18:37:41 +0000
Message-ID: <229335.patch.34b609f367bd@nixpkgs.nixlore.dev>
In-Reply-To: <229335@nixpkgs.nixlore.dev>
References: <229335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229335/commits/34b609f367bdd75a6e3d7b2c5701a33b5e233667
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/routedns/default.nix | 12 ++++++------
 pkgs/top-level/all-packages.nix            |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/routedns/default.nix b/pkgs/tools/networking/routedns/default.nix
index 4cf2c9eeeed8..722063147e08 100644
--- a/pkgs/tools/networking/routedns/default.nix
+++ b/pkgs/tools/networking/routedns/default.nix
@@ -5,25 +5,25 @@
 
 buildGoModule rec {
   pname = "routedns";
-  version = "0.1.5";
+  version = "0.1.20";
 
   src = fetchFromGitHub {
     owner = "folbricht";
     repo = "routedns";
-    # https://github.com/folbricht/routedns/issues/237
-    rev = "02f14a567fee2a289810979446f5260b8a31bf73";
-    sha256 = "sha256-oImimNBz1qizUPD6qHi73fGKNCu5cii99GIUo21e+bs=";
+    rev = "v${version}";
+    hash = "sha256-whMSqGsZTr6tj9jbUzkNanR69xfmvXC257DsHooqlkE=";
   };
 
-  vendorSha256 = "sha256-T6adpxJgOPGy+UOOlGAAf1gjk1wJxwOc9enfv9X3LBE=";
+  vendorHash = "sha256-XqrV/eBpKzFgNSG9yoP8iqzIEifXEMOCCfPbHo3YKZw=";
 
   subPackages = [ "./cmd/routedns" ];
 
+  ldflags = [ "-s" "-w" ];
+
   meta = with lib; {
     homepage = "https://github.com/folbricht/routedns";
     description = "DNS stub resolver, proxy and router";
     license = licenses.bsd3;
     maintainers = with maintainers; [ jsimonetti ];
-    platforms = platforms.linux;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a46b6afe7f6..863746d65e96 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33907,7 +33907,7 @@ with pkgs;
   robustirc-bridge = callPackage ../servers/irc/robustirc-bridge { };
 
   routedns = callPackage ../tools/networking/routedns {
-    buildGoModule = buildGo118Module; # build fails with 1.19
+    buildGoModule = buildGo119Module; # build fails with 1.20
   };
 
   skrooge = libsForQt5.callPackage ../applications/office/skrooge { };
