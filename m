From: "wearemnr" <wearemnr@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Added some `Iosevka` font variants
Date: Tue, 25 May 2021 15:26:01 +0000
Message-ID: <124393.patch.57594dd3a319@nixpkgs.nixlore.dev>
In-Reply-To: <124393@nixpkgs.nixlore.dev>
References: <124393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124393/commits/57594dd3a319b406a9af9f826e17f72a2a1ae618
X-GitHub-Login: wearemnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  9 +++++++
 .../data/fonts/iosevka-fixed-ss08/default.nix | 26 +++++++++++++++++++
 pkgs/data/fonts/iosevka-ss08/default.nix      | 26 +++++++++++++++++++
 pkgs/data/fonts/iosevka-term-ss08/default.nix | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 5 files changed, 91 insertions(+)
 create mode 100644 pkgs/data/fonts/iosevka-fixed-ss08/default.nix
 create mode 100644 pkgs/data/fonts/iosevka-ss08/default.nix
 create mode 100644 pkgs/data/fonts/iosevka-term-ss08/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a032f3017869..f7053502a088 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11551,4 +11551,13 @@
     github = "zupo";
     githubId = 311580;
   };
+   wearemnr = {                                                                     
+     name = "wearemnr";                                                             
+     email = "wearemnr@pm.me";                                           
+     github = "wearemnr";                                                           
+     githubId = 84216991;                                                         
+     keys = [{                                                                   
+       longkeyid = "rsa4096/0x57ACCBC2EF186569";                                 
+       fingerprint = "8446 8A86 646F CEAA 9FA2  B823 57AC CBC2 EF18 6569";       
+     }];
 }
diff --git a/pkgs/data/fonts/iosevka-fixed-ss08/default.nix b/pkgs/data/fonts/iosevka-fixed-ss08/default.nix
new file mode 100644
index 000000000000..8b0a30702786
--- /dev/null
+++ b/pkgs/data/fonts/iosevka-fixed-ss08/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchzip }:
+
+let
+  version = "6.1.3";
+in
+
+fetchzip rec {
+  name = "ttf-iosevka-fixed-ss08-${version}";
+
+  url = "https://github.com/be5invis/Iosevka/releases/download/v${version}/${name}.zip";
+
+  postFetch = ''
+    mkdir -p $out/share/fonts/
+    unzip -j $downloadedFile \*.ttf    -d $out/share/fonts/Iosevka-Fixed-SS08
+  '';
+
+  sha256 = "BYqybpqfEBu69H4K4/n7Dv3A9plNgM95sAg9E98GzoQ=";
+
+  meta = with lib; {
+    homepage = "https://github.com/be5invis/Iosevka";
+    description = "A font family with a great monospaced variant for programmers";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = [ maintainers.wearemnr ];
+  };
+}
diff --git a/pkgs/data/fonts/iosevka-ss08/default.nix b/pkgs/data/fonts/iosevka-ss08/default.nix
new file mode 100644
index 000000000000..a09d096daafd
--- /dev/null
+++ b/pkgs/data/fonts/iosevka-ss08/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchzip }:
+
+let
+  version = "6.1.3";
+in
+
+fetchzip rec {
+  name = "ttf-iosevka-ss08-${version}";
+
+  url = "https://github.com/be5invis/Iosevka/releases/download/v${version}/${name}.zip";
+
+  postFetch = ''
+    mkdir -p $out/share/fonts/
+    unzip -j $downloadedFile \*.ttf    -d $out/share/fonts/Iosevka-SS08
+  '';
+
+  sha256 = "nkmMsSBrkvTDfQQdJ0XXh4z5TapP1pEdYmMlgLhkm5A=";
+
+  meta = with lib; {
+    homepage = "https://github.com/be5invis/Iosevka";
+    description = "A font family with a great monospaced variant for programmers";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = [ maintainers.wearemnr ];
+  };
+}
diff --git a/pkgs/data/fonts/iosevka-term-ss08/default.nix b/pkgs/data/fonts/iosevka-term-ss08/default.nix
new file mode 100644
index 000000000000..da4e9c520a4f
--- /dev/null
+++ b/pkgs/data/fonts/iosevka-term-ss08/default.nix
@@ -0,0 +1,26 @@
+{ lib, fetchzip }:
+
+let
+  version = "6.1.3";
+in
+
+fetchzip rec {
+  name = "ttf-iosevka-term-ss08-${version}";
+
+  url = "https://github.com/be5invis/Iosevka/releases/download/v${version}/${name}.zip";
+
+  postFetch = ''
+    mkdir -p $out/share/fonts/
+    unzip -j $downloadedFile \*.ttf    -d $out/share/fonts/Iosevka-Term-SS08
+  '';
+
+  sha256 = "yKHCUtodZVzyxp1LJqqHl3nX6yjwZl/2g3kdReNxXMY=";
+
+  meta = with lib; {
+    homepage = "https://github.com/be5invis/Iosevka";
+    description = "A font family with a great monospaced variant for programmers";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = [ maintainers.wearemnr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d186e8e27f08..8b9aef591b43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21793,6 +21793,10 @@ in
 
   inriafonts = callPackage ../data/fonts/inriafonts { };
 
+  iosevka-ss08 = callPackage ../data/fonts/iosevka-ss08 {};
+  iosevka-term-ss08 = callPackage ../data/fonts/iosevka-term-ss08 {};
+  iosevka-fixed-ss08 = callPackage ../data/fonts/iosevka-fixed-ss08 {};
+
   iosevka = callPackage ../data/fonts/iosevka {};
   iosevka-bin = callPackage ../data/fonts/iosevka/bin.nix {};
 
