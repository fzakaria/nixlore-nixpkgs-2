From: "Fernando Silva" <fernandonsilva16@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] font-awesome: 5.15.3 -> 6.1.1
Date: Sun, 24 Apr 2022 02:06:24 +0000
Message-ID: <170037.patch.3fd5f63834b6@nixpkgs.nixlore.dev>
In-Reply-To: <170037@nixpkgs.nixlore.dev>
References: <170037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170037/commits/3fd5f63834b67e27c9a16a3a7c8239f21bcd6055
X-GitHub-Login: fersilva16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/font-awesome-5/default.nix | 45 -------------------
 pkgs/data/fonts/font-awesome/default.nix   | 51 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  7 +--
 3 files changed, 55 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/data/fonts/font-awesome-5/default.nix
 create mode 100644 pkgs/data/fonts/font-awesome/default.nix

diff --git a/pkgs/data/fonts/font-awesome-5/default.nix b/pkgs/data/fonts/font-awesome-5/default.nix
deleted file mode 100644
index 7f251232ebc1..000000000000
--- a/pkgs/data/fonts/font-awesome-5/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib, fetchFromGitHub }:
-let
-  font-awesome = { version, sha256, rev ? version}: fetchFromGitHub {
-    name = "font-awesome-${version}";
-
-
-    owner = "FortAwesome";
-    repo = "Font-Awesome";
-    inherit rev;
-
-    postFetch = ''
-      tar xf $downloadedFile --strip=1
-      install -m444 -Dt $out/share/fonts/opentype {fonts,otfs}/*.otf
-    '';
-
-    inherit sha256;
-
-    meta = with lib; {
-      description = "Font Awesome - OTF font";
-      longDescription = ''
-        Font Awesome gives you scalable vector icons that can instantly be customized.
-        This package includes only the OTF font. For full CSS etc. see the project website.
-      '';
-      homepage = "http://fortawesome.github.io/Font-Awesome/";
-      license = licenses.ofl;
-      platforms = platforms.all;
-      maintainers = with maintainers; [ abaldeau johnazoidberg ];
-    };
-  };
-in {
-  # Keeping version 4 because version 5 is incompatible for some icons. That
-  # means that projects which depend on it need to actively convert the
-  # symbols. See:
-  # https://github.com/greshake/i3status-rust/issues/130
-  # https://fontawesome.com/how-to-use/on-the-web/setup/upgrading-from-version-4
-  v4 = font-awesome {
-    version = "4.7.0";
-    rev = "v4.7.0";
-    sha256 = "1j8i32dq6rrlv3kf2hnq81iqks06kczaxjks7nw3zyq1231winm9";
-  };
-  v5 = font-awesome {
-    version = "5.15.3";
-    sha256 = "sha256-EDxk/yO3nMmtM/ytrAEgPYSBbep3rA3NrKkiqf3OsU0=";
-  };
-}
diff --git a/pkgs/data/fonts/font-awesome/default.nix b/pkgs/data/fonts/font-awesome/default.nix
new file mode 100644
index 000000000000..3403660b1e8f
--- /dev/null
+++ b/pkgs/data/fonts/font-awesome/default.nix
@@ -0,0 +1,51 @@
+{ lib, fetchFromGitHub }:
+let
+  font-awesome = { version, sha256, rev ? version }: fetchFromGitHub {
+    name = "font-awesome-${version}";
+
+
+    owner = "FortAwesome";
+    repo = "Font-Awesome";
+    inherit rev;
+
+    postFetch = ''
+      tar xf $downloadedFile --strip=1
+      install -m444 -Dt $out/share/fonts/opentype {fonts,otfs}/*.otf
+    '';
+
+    inherit sha256;
+
+    meta = with lib; {
+      description = "Font Awesome - OTF font";
+      longDescription = ''
+        Font Awesome gives you scalable vector icons that can instantly be customized.
+        This package includes only the OTF font. For full CSS etc. see the project website.
+      '';
+      homepage = "https://fontawesome.com/";
+      license = licenses.ofl;
+      platforms = platforms.all;
+      maintainers = with maintainers; [ abaldeau johnazoidberg ];
+    };
+  };
+in
+{
+  # Keeping version 4 and 5 because version 6 is incompatible for some icons. That
+  # means that projects which depend on it need to actively convert the
+  # symbols. See:
+  # https://github.com/greshake/i3status-rust/issues/130
+  # https://fontawesome.com/how-to-use/on-the-web/setup/upgrading-from-version-4
+  # https://fontawesome.com/v6/docs/web/setup/upgrade/
+  v4 = font-awesome {
+    version = "4.7.0";
+    rev = "v4.7.0";
+    sha256 = "1j8i32dq6rrlv3kf2hnq81iqks06kczaxjks7nw3zyq1231winm9";
+  };
+  v5 = font-awesome {
+    version = "5.15.3";
+    sha256 = "sha256-EDxk/yO3nMmtM/ytrAEgPYSBbep3rA3NrKkiqf3OsU0=";
+  };
+  v6 = font-awesome {
+    version = "6.1.1";
+    sha256 = "sha256-BjK1PJQFWtKDvfQ2Vh7BoOPqYucyvOG+2Pu/Kh+JpAA";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7845dd0191a..4b1705dd4939 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24121,9 +24121,10 @@ with pkgs;
   flat-remix-gtk = callPackage ../data/themes/flat-remix-gtk { };
   flat-remix-gnome = callPackage ../data/themes/flat-remix-gnome { };
 
-  font-awesome_4 = (callPackage ../data/fonts/font-awesome-5 { }).v4;
-  font-awesome_5 = (callPackage ../data/fonts/font-awesome-5 { }).v5;
-  font-awesome = font-awesome_5;
+  font-awesome_4 = (callPackage ../data/fonts/font-awesome { }).v4;
+  font-awesome_5 = (callPackage ../data/fonts/font-awesome { }).v5;
+  font-awesome_6 = (callPackage ../data/fonts/font-awesome { }).v6;
+  font-awesome = font-awesome_6;
 
   fraunces = callPackage ../data/fonts/fraunces { };
 
