From: "Jacek Generowicz" <jacg@my-post-office.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] banana-accounting: init at 10.0.12
Date: Sat, 25 Jun 2022 22:39:22 +0000
Message-ID: <179112.patch.2d14b908de18@nixpkgs.nixlore.dev>
In-Reply-To: <179112@nixpkgs.nixlore.dev>
References: <179112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179112/commits/2d14b908de18734700d05f236d46b8d323ae54c6
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/banana-accounting/default.nix      | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/applications/office/banana-accounting/default.nix

diff --git a/pkgs/applications/office/banana-accounting/default.nix b/pkgs/applications/office/banana-accounting/default.nix
new file mode 100644
index 000000000000..8cf061c8c33d
--- /dev/null
+++ b/pkgs/applications/office/banana-accounting/default.nix
@@ -0,0 +1,57 @@
+{ autoPatchelfHook
+, cairo
+, config
+, e2fsprogs
+, fetchurl
+, gmp
+, gtk3
+, libGL
+, libX11
+, lib
+, stdenv
+}:
+
+stdenv.mkDerivation {
+  pname = "banana-accounting";
+  version = "10.0.12";
+
+  srcs = fetchurl {
+    url = "https://www.banana.ch/accounting/files/bananaplus/exe/bananaplus.tgz";
+    hash = "sha256-Xs7K/Z6qM1fKKfYMkwAGznNR0Kt/gY7qTr8ZOriIdYw=";
+  };
+
+  sourceRoot = "./";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  buildInputs = [
+    cairo
+    e2fsprogs
+    gmp
+    gtk3
+    stdenv.cc.cc.lib
+    libGL
+    libX11
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    mv ./* $out
+    ln -s $out/usr/bin/bananaplus $out/bin/
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Accounting Software for small companies, associations and individuals";
+    homepage = "https://www.banana.ch/";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ jacg ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b396cf56189..5900c4c09005 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -265,6 +265,8 @@ with pkgs;
 
   bada-bib = callPackage ../applications/science/misc/bada-bib {};
 
+  banana-accounting = callPackage ../applications/office/banana-accounting {};
+
   bakelite = callPackage ../tools/backup/bakelite { };
 
   beyond-identity = callPackage ../tools/security/beyond-identity {};
