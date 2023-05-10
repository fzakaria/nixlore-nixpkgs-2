From: "Adriaan van der Bergh" <avanderbergh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shantell-sans: init at 1.008
Date: Wed, 10 May 2023 11:30:02 +0000
Message-ID: <231059.patch.de7a50fb865e@nixpkgs.nixlore.dev>
In-Reply-To: <231059@nixpkgs.nixlore.dev>
References: <231059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231059/commits/de7a50fb865e2d4f28d2bd017a3916201f20403c
X-GitHub-Login: avanderbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/shantell-sans/default.nix | 32 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/data/fonts/shantell-sans/default.nix

diff --git a/pkgs/data/fonts/shantell-sans/default.nix b/pkgs/data/fonts/shantell-sans/default.nix
new file mode 100644
index 000000000000..0c1f66973b24
--- /dev/null
+++ b/pkgs/data/fonts/shantell-sans/default.nix
@@ -0,0 +1,32 @@
+{ lib, stdenvNoCC, fetchzip }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "shantell-sans";
+  version = "1.008";
+
+  src = fetchzip {
+    url = "https://github.com/arrowtype/shantell-sans/releases/download/${version}/Shantell_Sans_${version}.zip";
+    hash = "sha256-hC8n2owpQO0OwaBuwMbli3sfcn6RB2rqkLzmSZY3Sks=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/fonts/truetype"
+
+    cd Shantell\ Sans\ ${version}/Desktop
+
+    mv Static $out/share/fonts/opentype
+    mv *.ttf $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A marker-style font built for creative expression, typographic play, and animation.";
+    homepage = "https://github.com/arrowtype/shantell-sans";
+    license = licenses.ofl;
+    maintainers = with maintainers; [ avanderbergh ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe305d8943c6..b9eaf2bfaa6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28576,6 +28576,8 @@ with pkgs;
 
   skeu = callPackage ../data/themes/skeu { };
 
+  shantell-sans = callPackage ../data/fonts/shantell-sans { };
+
   sweet = callPackage ../data/themes/sweet { };
 
   sweet-nova = callPackage ../data/themes/sweet-nova { };
