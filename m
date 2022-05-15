From: "Pierce Bartine" <piercebartine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xremap: init at 0.4.2
Date: Sun, 15 May 2022 06:58:32 +0000
Message-ID: <173106.patch.32b9edd97b2e@nixpkgs.nixlore.dev>
In-Reply-To: <173106@nixpkgs.nixlore.dev>
References: <173106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173106/commits/32b9edd97b2e6e9b29f747dc63ebecfd5fcf770f
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xremap/default.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/X11/xremap/default.nix

diff --git a/pkgs/tools/X11/xremap/default.nix b/pkgs/tools/X11/xremap/default.nix
new file mode 100644
index 000000000000..2ddb866dcf26
--- /dev/null
+++ b/pkgs/tools/X11/xremap/default.nix
@@ -0,0 +1,30 @@
+{ lib, fetchFromGitHub, rustPlatform, pkg-config, libX11 }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "xremap";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "k0kubun";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-0GlclKaXBnaWmLnby11ev+AuQSieIwE48b1mEs9+ovw=";
+  };
+
+  cargoSha256 = "sha256-Jz6GnM6TgYM3j7u9OySgJGEcj6ZV8A4Ku1woTLo4480=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libX11 ];
+
+  buildFeatures = [ "x11" ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Dynamic key remapper for X11 and Wayland";
+    homepage = "https://github.com/k0kubun/xremap";
+    platforms = platforms.linux;
+    license = licenses.mit;
+    maintainers = with maintainers; [ pbar1 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d0f42e685fa..73fdadb77cca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11613,6 +11613,8 @@ with pkgs;
 
   xprintidle-ng = callPackage ../tools/X11/xprintidle-ng {};
 
+  xremap = callPackage ../tools/X11/xremap { };
+
   xscast = callPackage ../applications/video/xscast { };
 
   xsettingsd = callPackage ../tools/X11/xsettingsd { };
