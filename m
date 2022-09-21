From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] akkoma-emoji/blobs_gg: init at unstable-2019-17-24
Date: Wed, 21 Sep 2022 19:09:57 +0000
Message-ID: <192285.patch.faa2d4fd4005@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285/commits/faa2d4fd40051070b1b042ed0f21fc0e50728df5
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/akkoma/emoji/blobs_gg.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  3 +++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/servers/akkoma/emoji/blobs_gg.nix

diff --git a/pkgs/servers/akkoma/emoji/blobs_gg.nix b/pkgs/servers/akkoma/emoji/blobs_gg.nix
new file mode 100644
index 000000000000..57d586d71780
--- /dev/null
+++ b/pkgs/servers/akkoma/emoji/blobs_gg.nix
@@ -0,0 +1,20 @@
+{ lib, fetchzip }:
+
+let
+  rev = "e764ba00b9c34524e3ff3ffd19a44fa2a5c296a5";
+in fetchzip {
+  pname = "blobs.gg";
+  version = "unstable-2019-07-24";
+
+  url = "https://git.pleroma.social/pleroma/emoji-index/-/raw/${rev}/packs/blobs_gg.zip";
+  hash = "sha256-dnOwW93xTyJKRnYgvPgsqZHNWod4y80aNhBSVKNk6do=";
+
+  stripRoot = false;
+
+  meta = with lib; {
+    description = "Blob emoji from blobs.gg repacked as APNG";
+    homepage = "https://blobs.gg";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mvs ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84feb733ccf1..469c1100e631 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1199,6 +1199,9 @@ with pkgs;
     pleroma-fe = callPackage ../servers/akkoma/pleroma-fe { };
     admin-fe = callPackage ../servers/akkoma/admin-fe { };
   };
+  akkoma-emoji = recurseIntoAttrs {
+    blobs_gg = callPackage ../servers/akkoma/emoji/blobs_gg.nix { };
+  };
 
   advancecomp = callPackage ../tools/compression/advancecomp {};
 
