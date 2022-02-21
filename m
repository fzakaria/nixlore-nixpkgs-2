From: "Benjamin Orthen" <benjamin.orthen@aisec.fraunhofer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cmake-language-server: build with pyparsing 3.0.6
Date: Mon, 21 Feb 2022 12:07:47 +0000
Message-ID: <161219.patch.ecf15bd939d2@nixpkgs.nixlore.dev>
In-Reply-To: <161219@nixpkgs.nixlore.dev>
References: <161219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161219/commits/ecf15bd939d23d2650b5269f046263c4cc2ce1ea
X-GitHub-Login: benotn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cmake-language-server/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/cmake-language-server/default.nix b/pkgs/development/tools/cmake-language-server/default.nix
index 663e0a5b66f1..f50afcd4669f 100644
--- a/pkgs/development/tools/cmake-language-server/default.nix
+++ b/pkgs/development/tools/cmake-language-server/default.nix
@@ -26,6 +26,11 @@ buildPythonApplication rec {
     ./disable-test-timeouts.patch
   ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'pyparsing = "^2.4"' 'pyparsing = "^3.0.6"'
+  '';
+
   nativeBuildInputs = [ poetry ];
   propagatedBuildInputs = [ pygls pyparsing ];
 
