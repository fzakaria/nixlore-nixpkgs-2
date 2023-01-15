From: "Adam Simpson" <adam@adamsimpson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crazydiskinfo: init at version 1.1.0
Date: Sun, 15 Jan 2023 20:43:12 +0000
Message-ID: <210978.patch.9e71c69b0c3e@nixpkgs.nixlore.dev>
In-Reply-To: <210978@nixpkgs.nixlore.dev>
References: <210978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210978/commits/9e71c69b0c3e995ed17dca86e804ef2d1137993b
X-GitHub-Login: asimpson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently builds against a
[PR][1] that fixes some cmake errors. I will submit a PR to build
against the main branch once that PR is merged.

[1]: https://github.com/otakuto/crazydiskinfo/pull/33
---
 maintainers/maintainer-list.nix               |  6 ++++
 .../misc/crazydiskinfo/default.nix            | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/misc/crazydiskinfo/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index abca427f1d86..0c83b2dae0c7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16325,4 +16325,10 @@
     github = "franzmondlichtmann";
     githubId = 105480088;
   };
+  asimpson = {
+    email = "adam@adamsimpson.net";
+    name = "Adam Simpson";
+    github = "asimpson";
+    githubId = 1048831;
+  };
 }
diff --git a/pkgs/applications/misc/crazydiskinfo/default.nix b/pkgs/applications/misc/crazydiskinfo/default.nix
new file mode 100644
index 000000000000..562e79d3f4a6
--- /dev/null
+++ b/pkgs/applications/misc/crazydiskinfo/default.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, cmake, ncurses, libatasmart, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "crazydiskinfo";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "pabs3";
+    repo = pname;
+    rev = "8563aa8636c37f0b889f3b4b27338691efdeac2b";
+    hash = "sha256-pfkJqVtrjoauUQRXLJGvnGWx+TpkbdN62h5raVdqb1g=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ ncurses libatasmart ];
+
+  configurePhase = ''
+    mkdir build
+    cd build
+    cmake ..
+  '';
+
+  installPhase = "install -D crazy $out/bin/crazy";
+
+  meta = with lib; {
+    description = "crazydiskinfo provides a TUI that surfaces smart data and uses Crystal Disk Info's algorithm for disk health and temperatures.";
+    homepage = "https://github.com/otakuto/crazydiskinfo";
+    license = licenses.mit;
+    maintainers = with maintainers; [ asimpson ];
+    platforms = platforms.linux;
+    mainProgram = "crazy";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc4a079783f9..57101228ba0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38585,4 +38585,6 @@ with pkgs;
   jfrog-cli = callPackage ../tools/misc/jfrog-cli { };
 
   ov = callPackage ../tools/text/ov { };
+
+  crazydiskinfo = callPackage ../applications/misc/crazydiskinfo { };
 }
