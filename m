From: "xvuko" <nix@vuko.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linuxdoc-tools: init at 0.9.82
Date: Sat, 14 Nov 2020 12:05:53 +0000
Message-ID: <103804.patch.4192a72d08b8@nixpkgs.nixlore.dev>
In-Reply-To: <103804@nixpkgs.nixlore.dev>
References: <103804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103804/commits/4192a72d08b81317389ea29bd603393dab7b64d5
X-GitHub-Login: xvuko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../text/sgml/linuxdoc-tools/default.nix      | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/tools/text/sgml/linuxdoc-tools/default.nix

diff --git a/pkgs/tools/text/sgml/linuxdoc-tools/default.nix b/pkgs/tools/text/sgml/linuxdoc-tools/default.nix
new file mode 100644
index 000000000000..18755524d647
--- /dev/null
+++ b/pkgs/tools/text/sgml/linuxdoc-tools/default.nix
@@ -0,0 +1,62 @@
+{ stdenv, lib, makeWrapper, fetchFromGitLab, openjade, gnumake, perl, flex,
+gnused, coreutils, which, opensp, groff, texlive, texinfo, withLatex ? false }:
+
+stdenv.mkDerivation rec {
+  version = "0.9.82";
+  pname = "linuxdoc-tools";
+
+  src = fetchFromGitLab {
+    rev = version;
+    owner = "agmartin";
+    repo = "linuxdoc-tools";
+    sha256 = "17v9ilh79av4n94vk4m52aq57ykb9myffxd2qr8kb8b3xnq5d36z";
+  };
+
+  outputs = [ "out" "man" "doc" ];
+
+  configureFlagsArray = [
+    ("--enable-docs=txt info lyx html rtf" + lib.optionalString withLatex " pdf")
+  ];
+
+  LEX="flex";
+
+  postInstall = ''
+    wrapProgram $out/bin/linuxdoc \
+      --prefix PATH : "${stdenv.lib.makeBinPath buildInputs}:$out/bin" \
+      --prefix PERL5LIB : "$out/share/linuxdoc-tools/"
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    pushd doc/example
+    substituteInPlace Makefile \
+      --replace "COMMAND=linuxdoc" "COMMAND=$out/bin/linuxdoc" \
+      ${ lib.optionalString (!withLatex) "--replace '.tex .dvi .ps .pdf' ''"}
+    make
+    popd
+  '';
+
+  nativeBuildInputs = [ gnumake flex which makeWrapper ];
+
+  buildInputs = [ opensp groff texinfo perl gnused coreutils]
+    ++ lib.optionals withLatex [ texlive.combined.scheme-medium ];
+
+  meta = with stdenv.lib; {
+    description = "Toolset for processing LinuxDoc DTD SGML files";
+
+    longDescription =
+    ''A collection of text formatters which understands a LinuxDoc DTD SGML
+      source file. Each formatter (or "back-end") renders the source file into
+      a variety of output formats, including HTML, TeX, DVI, PostScript, plain
+      text, and groff source in manual-page format. The linuxdoc suite is
+      provided for backward compatibility, because there are still many useful
+      documents written in LinuxDoc DTD sgml source.
+    '';
+
+    homepage = "https://gitlab.com/agmartin/linuxdoc-tools";
+    license = licenses.gpl3Plus; # and some more permisive licenses
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ xvuko ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e0efbb8d70a..de4f553694d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2318,6 +2318,8 @@ in
 
   linuxptp = callPackage ../os-specific/linux/linuxptp { };
 
+  linuxdoc-tools = callPackage ../tools/text/sgml/linuxdoc-tools { };
+
   lite = callPackage ../applications/editors/lite { };
 
   loadwatch = callPackage ../tools/system/loadwatch { };
