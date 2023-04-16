From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hybrid-bar: init at 0.4.9 (based on #200208)
Date: Sun, 16 Apr 2023 12:35:29 +0000
Message-ID: <226459.patch.bdf1af578ff6@nixpkgs.nixlore.dev>
In-Reply-To: <226459@nixpkgs.nixlore.dev>
References: <226459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226459/commits/bdf1af578ff6ba051491f1bbe0a8d0c394da52c1
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hybrid-bar/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/applications/misc/hybrid-bar/default.nix

diff --git a/pkgs/applications/misc/hybrid-bar/default.nix b/pkgs/applications/misc/hybrid-bar/default.nix
new file mode 100644
index 000000000000..1e7c841eb3fe
--- /dev/null
+++ b/pkgs/applications/misc/hybrid-bar/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, stdenv
+, pkg-config
+, atk
+, gtk3
+, pango
+, gdk-pixbuf
+, gtk-layer-shell
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hybrid-bar";
+  version = "0.4.9";
+
+  src = fetchFromGitHub {
+    owner = "vars1ty";
+    repo = "HybridBar";
+    rev = version;
+    hash = "sha256-e9QVDDN8AtCZYuYqef1rzLJ0mklaKXzxgj+ZqGrSYEY=";
+  };
+
+  cargoHash = "sha256-9vHoa7t9XA7zuN7MLG8Q5pDae6dznYrGMKp6H8/+Iu0=";
+
+  buildInputs = [
+    gtk3
+    pango
+    gdk-pixbuf
+    atk
+    gtk-layer-shell
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  meta = with lib; {
+    description = "A status bar focused on wlroots Wayland compositors";
+    homepage = "https://github.com/vars1ty/HybridBar";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ ocfox ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 261872100c73..93bac2f5015a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8469,6 +8469,8 @@ with pkgs;
 
   hw-probe = perlPackages.callPackage ../tools/system/hw-probe { };
 
+  hybrid-bar = callPackage ../applications/misc/hybrid-bar { };
+
   hybridreverb2 = callPackage ../applications/audio/hybridreverb2 {
     stdenv = gcc8Stdenv;
   };
