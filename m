From: "Maxim Karasev" <mxkrsv@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] paratype-pt-astra-serif: init at 1.003
Date: Sun, 02 Apr 2023 14:40:00 +0000
Message-ID: <224373.patch.7ededdefec0d@nixpkgs.nixlore.dev>
In-Reply-To: <224373@nixpkgs.nixlore.dev>
References: <224373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224373/commits/7ededdefec0d0d8d2be1c926f54f88e312d713c7
X-GitHub-Login: mxkrsv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/paratype-pt/astra-serif.nix | 32 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/data/fonts/paratype-pt/astra-serif.nix

diff --git a/pkgs/data/fonts/paratype-pt/astra-serif.nix b/pkgs/data/fonts/paratype-pt/astra-serif.nix
new file mode 100644
index 000000000000..d4ad326845ca
--- /dev/null
+++ b/pkgs/data/fonts/paratype-pt/astra-serif.nix
@@ -0,0 +1,32 @@
+{ lib, stdenvNoCC, fetchzip }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "paratype-pt-astra-serif";
+  version = "1.003";
+
+  src = fetchzip {
+    urls = [
+      "https://astralinux.ru/information/fonts-astra/font-ptastra-serif-ver1003.zip"
+    ];
+    stripRoot = false;
+    hash = "sha256-P8jJ8v1/NTY3mW6whMyQlW0uRkfHUAx5cl17lhw3aDE=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 *.ttf -t $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.paratype.ru/fonts/pt/pt-astra-serif";
+    description = "Serif font that is a metric analog of Times New Roman";
+
+    license = licenses.ofl;
+
+    platforms = platforms.all;
+    maintainers = with maintainers; [ mxkrsv ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61947c4afdf0..a57432aff245 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28159,6 +28159,7 @@ with pkgs;
   paratype-pt-mono = callPackage ../data/fonts/paratype-pt/mono.nix { };
   paratype-pt-sans = callPackage ../data/fonts/paratype-pt/sans.nix { };
   paratype-pt-serif = callPackage ../data/fonts/paratype-pt/serif.nix { };
+  paratype-pt-astra-serif = callPackage ../data/fonts/paratype-pt/astra-serif.nix { };
 
   pari-galdata = callPackage ../data/misc/pari-galdata { };
 
