From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fairfax-hd: init at unstable-2022-09-04
Date: Wed, 21 Sep 2022 10:37:41 +0000
Message-ID: <192231.patch.eb4ddea628dd@nixpkgs.nixlore.dev>
In-Reply-To: <192231@nixpkgs.nixlore.dev>
References: <192231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192231/commits/eb4ddea628ddb5d8f24387c3b02cf41587d0c93f
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/fairfax-hd/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/data/fonts/fairfax-hd/default.nix

diff --git a/pkgs/data/fonts/fairfax-hd/default.nix b/pkgs/data/fonts/fairfax-hd/default.nix
new file mode 100644
index 000000000000..e2d13dd761cc
--- /dev/null
+++ b/pkgs/data/fonts/fairfax-hd/default.nix
@@ -0,0 +1,23 @@
+{ lib, fetchgit }:
+
+fetchgit {
+  name = "fairfax-hd-unstable-2022-09-04";
+  url = "https://github.com/kreativekorp/open-relay.git";
+  sparseCheckout = "FairfaxHD";
+  rev = "cbaca8d9d6d65bddbc05dd3e20b7063639f6664a";
+
+  postFetch = ''
+    mv $out/* .
+    mkdir -p $out/share/fonts/truetype
+    cp ./FairfaxHD/*.ttf $out/share/fonts/truetype
+  '';
+
+  hash = "sha256-JpmVFW2tGF34ZpvJlS1txVhuych+THKEsvl25l9k4CQ=";
+
+  meta = with lib; {
+    homepage = "https://www.kreativekorp.com/software/fonts/fairfaxhd/";
+    description = "Fairfax HD fonts";
+    license = licenses.ofl;
+    maintainers = with maintainers; [ anselmschueler ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e73851eb2c8..5d466834a31c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25339,6 +25339,8 @@ with pkgs;
 
   f5_6 = callPackage ../data/fonts/f5_6 { };
 
+  fairfax-hd = callPackage ../data/fonts/fairfax-hd { };
+
   faba-icon-theme = callPackage ../data/icons/faba-icon-theme { };
 
   faba-mono-icons = callPackage ../data/icons/faba-mono-icons { };
