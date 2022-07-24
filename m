From: "Daniel Thwaites" <danthwaites30@btinternet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtklock: init at 1.3.0
Date: Sun, 24 Jul 2022 17:23:56 +0000
Message-ID: <182723.patch.95fb88ec67a9@nixpkgs.nixlore.dev>
In-Reply-To: <182723@nixpkgs.nixlore.dev>
References: <182723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182723/commits/95fb88ec67a95b2a63c938c5a32626a7a2d8bfc5
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/screensavers/gtklock/default.nix | 27 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/misc/screensavers/gtklock/default.nix

diff --git a/pkgs/misc/screensavers/gtklock/default.nix b/pkgs/misc/screensavers/gtklock/default.nix
new file mode 100644
index 000000000000..52d223f8e5e8
--- /dev/null
+++ b/pkgs/misc/screensavers/gtklock/default.nix
@@ -0,0 +1,27 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, gtk3, gtk-layer-shell, pam, scdoc }:
+
+stdenv.mkDerivation rec {
+  pname = "gtklock";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "jovanlanik";
+    repo = "gtklock";
+    rev = "v${version}";
+    sha256 = "6catuQ4AP3TuAmI8+YSKGV0eOrm+E7rEFWBoC4oDx0s=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ gtk3 gtk-layer-shell pam scdoc ];
+
+  installPhase = ''
+    DESTDIR=$out PREFIX="" make install
+  '';
+
+  meta = with lib; {
+    description = "GTK-based lockscreen for Wayland";
+    homepage = "https://github.com/jovanlanik/gtklock#readme";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ danth ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df78a2be376e..3c8c6d66ddb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34730,6 +34730,8 @@ with pkgs;
     buildGoModule = buildGo117Module;
   };
 
+  gtklock = callPackage ../misc/screensavers/gtklock { };
+
   guetzli = callPackage ../applications/graphics/guetzli { };
 
   gummi = callPackage ../applications/misc/gummi { };
