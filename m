From: =?utf-8?q?Edvin_K=C3=A4llstr=C3=B6m?= <edvin.kallstrom@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wmenu: init at 0.1.2
Date: Sat, 25 Feb 2023 18:38:10 +0000
Message-ID: <218300.patch.c4c109f8215e@nixpkgs.nixlore.dev>
In-Reply-To: <218300@nixpkgs.nixlore.dev>
References: <218300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218300/commits/c4c109f8215ee52e08eb65aba4f4833e14b1b476
X-GitHub-Login: Eken-beep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wmenu/default.nix | 48 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/applications/misc/wmenu/default.nix

diff --git a/pkgs/applications/misc/wmenu/default.nix b/pkgs/applications/misc/wmenu/default.nix
new file mode 100644
index 000000000000..2e045eb2bf4b
--- /dev/null
+++ b/pkgs/applications/misc/wmenu/default.nix
@@ -0,0 +1,48 @@
+{ lib
+, stdenv
+, fetchFromSourcehut
+, fetchpatch
+, pkg-config
+, meson
+, ninja
+, cairo
+, pango
+, wayland
+, wayland-protocols
+, libxkbcommon
+, scdoc
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wmenu";
+  version = "0.1.2";
+
+  strictDeps = true;
+
+  src = fetchFromSourcehut {
+    owner = "~adnano";
+    repo = "wmenu";
+    rev = version;
+    hash = "sha256-mS4qgf2sjgswasZXsmnbIWlqVv+Murvx1/ob0G3xsws=";
+  };
+
+  # Patch needed to remove build warning, gets merged in next release
+  patches = [
+    (fetchpatch {
+      url = "https://git.sr.ht/~adnano/wmenu/commit/ba10072cdec9b0d4b51bcf305ff27dcf3003ae42.patch";
+      hash = "sha256-XF7xmEnsKlExMJQ5iS7wQG9Ja6ocrR0YvQuWFfByKVA=";
+    })
+  ];
+
+  nativeBuildInputs = [ pkg-config meson ninja ];
+  buildInputs = [ cairo pango wayland libxkbcommon wayland-protocols scdoc ];
+
+  meta = with lib; {
+    description = "An efficient dynamic menu for Sway and wlroots based Wayland compositors";
+    homepage = "https://git.sr.ht/~adnano/wmenu";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ eken ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27359d4df425..54c17ce0a895 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39091,6 +39091,8 @@ with pkgs;
 
   wfuzz = with python3Packages; toPythonApplication wfuzz;
 
+  wmenu = callPackage ../applications/misc/wmenu { };
+
   bemenu = callPackage ../applications/misc/bemenu { };
 
   _9menu = callPackage ../applications/misc/9menu { };
