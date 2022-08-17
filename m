From: "Quantenzitrone" <quantenzitrone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] adwaita-dark-amoled-theme: init at 2022-07-11
Date: Wed, 17 Aug 2022 16:14:39 +0000
Message-ID: <187146.patch.582cc8dd7132@nixpkgs.nixlore.dev>
In-Reply-To: <187146@nixpkgs.nixlore.dev>
References: <187146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187146/commits/582cc8dd7132cf54fb0abb74d80fb83f6b7bc425
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../themes/adwaita-dark-amoled/default.nix    | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/data/themes/adwaita-dark-amoled/default.nix

diff --git a/pkgs/data/themes/adwaita-dark-amoled/default.nix b/pkgs/data/themes/adwaita-dark-amoled/default.nix
new file mode 100644
index 000000000000..8f49a55f0808
--- /dev/null
+++ b/pkgs/data/themes/adwaita-dark-amoled/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchzip }:
+
+stdenv.mkDerivation rec {
+  pname = "adwaita-dark-amoled-theme";
+  version = "2022-07-11";
+  revision = "52d3774f0bb91c8802ce4ab04e23ef0480d4da8c";
+
+  src = fetchzip {
+    url = "https://gitlab.com/tearch-linux/artworks/themes-and-icons/adwaita-dark-amoled/-/archive/${revision}/adwaita-dark-amoled-${revision}.zip";
+    sha256 = "BfJc0LXDClYSAR1gvXRPDM+orP/fbpiy7BG94+dlcoo=";
+  };
+
+  dontbuild = true;
+
+  installPhase = ''
+    mkdir -p $out/share/themes/Adwaita-dark-amoled
+    cp -r . $out/share/themes/Adwaita-dark-amoled
+  '';
+
+  preferLocalBuild = true;
+
+  meta = with lib; {
+    description = "A full black GTK3 theme, based on Adwaita";
+    homepage = "https://gitlab.com/tearch-linux/artworks/themes-and-icons/adwaita-dark-amoled";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ quantenzitrone ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6f09a87fddf..2868165c6ff4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24729,6 +24729,8 @@ with pkgs;
 
   adementary-theme = callPackage ../data/themes/adementary { };
 
+  adwaita-dark-amoled-theme = callPackage ../data/themes/adwaita-dark-amoled { };
+
   adwaita-qt = libsForQt5.callPackage ../data/themes/adwaita-qt { };
 
   agave = callPackage ../data/fonts/agave { };
