From: "Maxim Karasev" <mxkrsv@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] paratype-pt-astra-sans: init at 1.002
Date: Sun, 02 Apr 2023 14:40:01 +0000
Message-ID: <224373.patch.403c584ab527@nixpkgs.nixlore.dev>
In-Reply-To: <224373@nixpkgs.nixlore.dev>
References: <224373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224373/commits/403c584ab5272bede5653e24383d156f270149ad
X-GitHub-Login: mxkrsv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/paratype-pt/astra-sans.nix | 32 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/data/fonts/paratype-pt/astra-sans.nix

diff --git a/pkgs/data/fonts/paratype-pt/astra-sans.nix b/pkgs/data/fonts/paratype-pt/astra-sans.nix
new file mode 100644
index 000000000000..bab0dcf986f7
--- /dev/null
+++ b/pkgs/data/fonts/paratype-pt/astra-sans.nix
@@ -0,0 +1,32 @@
+{ lib, stdenvNoCC, fetchzip }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "paratype-pt-astra-sans";
+  version = "1.002";
+
+  src = fetchzip {
+    urls = [
+      "https://astralinux.ru/information/fonts-astra/font-ptastrasans-ttf-ver1002.zip"
+    ];
+    stripRoot = false;
+    hash = "sha256-Jm8CJzMPq6VgTXgbN6QU78PS3Y0ekM8cSnveuI6xG4E=";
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
+    homepage = "https://www.paratype.ru/fonts/pt/pt-astra-sans";
+    description = "Sans font that is metrically coordinated with PT Astra Serif";
+
+    license = licenses.ofl;
+
+    platforms = platforms.all;
+    maintainers = with maintainers; [ mxkrsv ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a57432aff245..b201a31455be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28159,6 +28159,7 @@ with pkgs;
   paratype-pt-mono = callPackage ../data/fonts/paratype-pt/mono.nix { };
   paratype-pt-sans = callPackage ../data/fonts/paratype-pt/sans.nix { };
   paratype-pt-serif = callPackage ../data/fonts/paratype-pt/serif.nix { };
+  paratype-pt-astra-sans = callPackage ../data/fonts/paratype-pt/astra-sans.nix { };
   paratype-pt-astra-serif = callPackage ../data/fonts/paratype-pt/astra-serif.nix { };
 
   pari-galdata = callPackage ../data/misc/pari-galdata { };
