From: "Daniel Weipert" <code@drogueronin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpDocumentor: init at 3.3.1
Date: Sun, 19 Mar 2023 09:11:21 +0000
Message-ID: <221985.patch.abce13991bb3@nixpkgs.nixlore.dev>
In-Reply-To: <221985@nixpkgs.nixlore.dev>
References: <221985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221985/commits/abce13991bb3c471be0b3c258431723eb42a43e5
X-GitHub-Login: dweipert-3138720606
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/phpDocumentor/default.nix | 32 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/misc/phpDocumentor/default.nix

diff --git a/pkgs/tools/misc/phpDocumentor/default.nix b/pkgs/tools/misc/phpDocumentor/default.nix
new file mode 100644
index 000000000000..dd24709af80d
--- /dev/null
+++ b/pkgs/tools/misc/phpDocumentor/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchurl, makeWrapper, lib, php }:
+
+stdenv.mkDerivation rec {
+  pname = "phpDocumentor";
+  version = "3.3.1";
+
+  src = fetchurl {
+    url = "https://github.com/phpDocumentor/phpDocumentor/releases/download/v${version}/phpDocumentor.phar";
+    sha256 = "SpPSeP1FgfF3YJAxNNhfzePUDZP3OcjGSPPtAsnD57s=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    install -D $src $out/libexec/phpDocumentor/phpDocumentor.phar
+    makeWrapper ${php}/bin/php $out/bin/phpdoc \
+      --add-flags "$out/libexec/phpDocumentor/phpDocumentor.phar"
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "PHP documentation generator";
+    license = licenses.mit;
+    homepage = "https://phpdoc.org";
+    changelog = "https://github.com/phpDocumentor/phpDocumentor/releases/tag/v${version}";
+    maintainers = with maintainers; teams.php.members;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ecd3ce9900a8..2aeb5a865475 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1571,6 +1571,8 @@ with pkgs;
 
   pferd = callPackage ../tools/misc/pferd { };
 
+  phpDocumentor = callPackage ../tools/misc/phpDocumentor { };
+
   proycon-wayout = callPackage ../tools/wayland/proycon-wayout { };
 
   q = callPackage ../tools/networking/q { };
