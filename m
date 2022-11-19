From: "tshaynik" <tshaynik@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemminx: init at 0.22.0
Date: Sat, 19 Nov 2022 12:01:42 +0000
Message-ID: <201885.patch.5cbd1e9970fb@nixpkgs.nixlore.dev>
In-Reply-To: <201885@nixpkgs.nixlore.dev>
References: <201885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201885/commits/5cbd1e9970fbb8e5491fdea10f374b81e29df736
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add LemMinX LSP server for XML
---
 pkgs/development/tools/lemminx/default.nix | 38 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/tools/lemminx/default.nix

diff --git a/pkgs/development/tools/lemminx/default.nix b/pkgs/development/tools/lemminx/default.nix
new file mode 100644
index 000000000000..bedfbe21fd51
--- /dev/null
+++ b/pkgs/development/tools/lemminx/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, lib, fetchurl, unzip, zlib, autoPatchelfHook }:
+
+stdenv.mkDerivation rec {
+  pname = "lemminx";
+  version = "0.22.0";
+
+  src = fetchurl {
+    url = "https://github.com/redhat-developer/vscode-xml/releases/download/${version}/lemminx-linux.zip";
+    sha256 = "sha256-cbRqdgYHHClnlTWgA1vBdbAT6EzD7ygvfM9Zppl5czo=";
+  };
+
+  nativeBuildInputs = [ unzip autoPatchelfHook ];
+  buildInputs = [ zlib ];
+
+  unpackPhase = ''
+    unzip $src
+  '';
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    cp lemminx-linux $out/bin/lemminx
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/eclipse/lemminx";
+    description = "XML Language server";
+    longDescription = ''
+      LemMinX is a XML language specific implementation of the Language Server Protocol and can be used
+      with any editor that supports the protocol, to offer good support for the XML Language.
+    '';
+    license = lib.licenses.epl20;
+    maintainers = with maintainers; [ tshaynik ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b406a4a68553..40ddc7dc8f88 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17336,6 +17336,8 @@ with pkgs;
 
   lemon = callPackage ../development/tools/parsing/lemon { };
 
+  lemminx = callPackage ../development/tools/lemminx { };
+
   lenmus = callPackage ../applications/misc/lenmus { };
 
   lightningcss = callPackage ../development/tools/lightningcss { };
