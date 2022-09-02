From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/25] debug: enable debug build
Date: Fri, 02 Sep 2022 20:01:19 +0000
Message-ID: <189504.patch.f08b6eea70e4@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/f08b6eea70e46baac6fc829e24f56f96202bd763
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index a4194eea065a..55859ec863ba 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -64,6 +64,10 @@ stdenv.mkDerivation rec {
 
   buildFlags = optional withDocumentation "docs";
 
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Debug"
+  ];
+
   installFlags = [ "INSTALL_ROOT=$(out)" ] ++ optional withDocumentation "install_docs";
 
   qtWrapperArgs = [ "--set-default PERFPROFILER_PARSER_FILEPATH ${lib.getBin perf}/bin" ];
