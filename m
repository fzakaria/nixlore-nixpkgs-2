From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] durdraw: init at 0.20.2
Date: Sat, 03 Jun 2023 09:17:41 +0000
Message-ID: <235730.patch.d2b3097fadd4@nixpkgs.nixlore.dev>
In-Reply-To: <235730@nixpkgs.nixlore.dev>
References: <235730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235730/commits/d2b3097fadd4488d3ecd9dbc441dc21663edbc1f
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/durdraw/default.nix | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/graphics/durdraw/default.nix

diff --git a/pkgs/applications/graphics/durdraw/default.nix b/pkgs/applications/graphics/durdraw/default.nix
new file mode 100644
index 000000000000..58442e6d0ef1
--- /dev/null
+++ b/pkgs/applications/graphics/durdraw/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+, ansilove
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "durdraw";
+  version = "0.20.2";
+
+  src = fetchFromGitHub {
+    owner = "cmang";
+    repo = pname;
+    rev = version;
+    hash = "sha256-J5kDnK0Fp2E/7aaBRB1kuew9g2uSdRQ84k0WFWco9SE=";
+  };
+
+  propagatedBuildInputs = [ ansilove ] ++ (with python3Packages; [ pillow ]);
+
+  meta = with lib; {
+    homepage = "http://durdraw.org";
+    description = "ASCII art editor";
+    longDescription = ''
+      Durdraw is an ASCII, ANSI and Unicode art editor for UNIX-like systems
+      (Linux, macOS, etc). It runs in the terminal and supports frame-based
+      animation, custom themes, 256 color, terminal mouse input, IRC color
+      export, Unicode and Code Page 437 block characters, and other interesting
+      features.
+    '';
+    license = licenses.isc;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ foo-dogsquared ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd25e004ff03..e4d0df462332 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18381,6 +18381,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  durdraw = callPackage ../applications/graphics/durdraw { };
+
   dwfv = callPackage ../applications/science/electronics/dwfv { };
 
   dwz = callPackage ../development/tools/misc/dwz { };
