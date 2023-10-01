From: "Mikael Fangel" <34864484+MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octant{,-desktop}: mark as insecure (CVE-2023-5217)
Date: Sun, 01 Oct 2023 18:10:14 +0000
Message-ID: <258448.patch.da100fa4fff0@nixpkgs.nixlore.dev>
In-Reply-To: <258448@nixpkgs.nixlore.dev>
References: <258448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258448/commits/da100fa4fff0489c4e062edeb5363510487b064c
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/octant/default.nix | 1 +
 pkgs/applications/networking/cluster/octant/desktop.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/octant/default.nix b/pkgs/applications/networking/cluster/octant/default.nix
index 733e4c04a9cc..b638a157f261 100644
--- a/pkgs/applications/networking/cluster/octant/default.nix
+++ b/pkgs/applications/networking/cluster/octant/default.nix
@@ -63,5 +63,6 @@ stdenv.mkDerivation rec {
     license = licenses.asl20;
     maintainers = with maintainers; [ jk ];
     platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+    knownVulnerabilities = [ "CVE-2023-5217" ];
   };
 }
diff --git a/pkgs/applications/networking/cluster/octant/desktop.nix b/pkgs/applications/networking/cluster/octant/desktop.nix
index b34e167e8c94..be58a52a6527 100644
--- a/pkgs/applications/networking/cluster/octant/desktop.nix
+++ b/pkgs/applications/networking/cluster/octant/desktop.nix
@@ -69,6 +69,7 @@ let
     license = licenses.asl20;
     maintainers = with maintainers; [ jk ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    knownVulnerabilities = [ "CVE-2023-5217" ];
   };
 
 in
