From: "nat-418" <93013864+nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mustache.tcl: init at 1.1.3.4
Date: Thu, 11 May 2023 20:45:02 +0000
Message-ID: <231351.patch.c7f171bb1466@nixpkgs.nixlore.dev>
In-Reply-To: <231351@nixpkgs.nixlore.dev>
References: <231351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231351/commits/c7f171bb1466d3a648ea159b8657550e25aa6c79
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/mustache-tcl/default.nix        | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/libraries/mustache-tcl/default.nix

diff --git a/pkgs/development/libraries/mustache-tcl/default.nix b/pkgs/development/libraries/mustache-tcl/default.nix
new file mode 100644
index 000000000000..063c8ea36f71
--- /dev/null
+++ b/pkgs/development/libraries/mustache-tcl/default.nix
@@ -0,0 +1,32 @@
+{ lib, fetchFromGitHub, tcl, tcllib }:
+
+tcl.mkTclDerivation rec {
+  pname = "mustache-tcl";
+  version = "1.1.3.4";
+
+  src = fetchFromGitHub {
+    owner = "ianka";
+    repo = "mustache.tcl";
+    rev = "v${version}";
+    sha256 = "sha256-apM57LEZ0Y9hXcEPWrKYOoTVtP5QSqiaQrjTHQc3pc4=";
+  };
+
+  buildInputs = [
+    tcllib
+  ];
+
+  unpackPhase = ''
+    mkdir -p $out/lib/mustache-tcl
+    cp $src/mustache.tcl $out/lib/mustache-tcl/mustache.tcl
+    cp $src/pkgIndex.tcl $out/lib/mustache-tcl/pkgIndex.tcl
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/ianka/mustache.tcl";
+    description = "Tcl implementation of the mustache templating language";
+    license = licenses.bsd2;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ nat-418 ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4b52924cb15e..f1dd4f865382 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28350,6 +28350,8 @@ with pkgs;
 
   mustache-spec = callPackage ../data/documentation/mustache-spec { };
 
+  mustache-tcl = callPackage ../development/libraries/mustache-tcl { };
+
   mustache-go = callPackage ../development/tools/mustache-go { };
 
   mustache-hpp = callPackage ../development/libraries/mustache-hpp { };
