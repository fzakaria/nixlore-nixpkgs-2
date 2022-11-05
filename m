From: =?utf-8?q?David_S=C3=A1nchez?= <david.sanchez.lt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcctl: init at 1.0.0.alpha5
Date: Sat, 05 Nov 2022 00:53:38 +0000
Message-ID: <199609.patch.99e9dbb33a30@nixpkgs.nixlore.dev>
In-Reply-To: <199609@nixpkgs.nixlore.dev>
References: <199609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199609/commits/99e9dbb33a301c641a32b35b5bcc8ca8278fe5e8
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kcctl/default.nix | 55 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/tools/kcctl/default.nix

diff --git a/pkgs/development/tools/kcctl/default.nix b/pkgs/development/tools/kcctl/default.nix
new file mode 100644
index 000000000000..d3bf54e26c10
--- /dev/null
+++ b/pkgs/development/tools/kcctl/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, fetchzip
+, zlib
+, autoPatchelfHook
+,
+}:
+stdenv.mkDerivation rec {
+  name = "kcctl";
+  version = "1.0.0.alpha5";
+
+  baseURL = "https://github.com/kcctl/kcctl/releases/download/v${builtins.replaceStrings ["a"] ["A"] version}/${name}-${version}";
+
+  meta = with lib; {
+    description = "A modern and intuitive command line client for Kafka Connect";
+    homepage = "https://github.com/kcctl/kcctl";
+    license = licenses.asl20;
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+  };
+
+  src =
+    if stdenv.isLinux
+    then
+      fetchzip
+        {
+          url = "${baseURL}-linux-x86_64.zip";
+          sha256 = "sha256-FJOZrTzAXBh6K1HL4EF/4+doJWdua10+XH4nwSvS9No=";
+        }
+    else if stdenv.isDarwin
+    then
+      fetchzip
+        {
+          url = "${baseURL}-osx-x86_64.zip";
+          sha256 = "sha256-dhUcKys4Np2LlL9RtJtHT3osXupkbodP/4s9EW9MKM8=";
+        }
+    else throw "Unsupported system: ${stdenv.system}";
+
+  buildInputs = [
+    zlib
+  ];
+
+  nativeBuildInputs = lib.optionals stdenv.isLinux [
+    autoPatchelfHook
+  ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -m755 -D source/bin/kcctl $out/bin/kcctl
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08b32c09b8f7..75c84f6f0f67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17252,6 +17252,8 @@ with pkgs;
 
   kcat = callPackage ../development/tools/kcat { };
 
+  kcctl = callPackage ../development/tools/kcctl { };
+
   kcc = libsForQt5.callPackage ../applications/graphics/kcc { };
 
   kconfig-frontends = callPackage ../development/tools/misc/kconfig-frontends {
