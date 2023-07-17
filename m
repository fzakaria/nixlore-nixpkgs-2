From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nanoemoji: avoid escaping hell
Date: Mon, 17 Jul 2023 12:25:51 +0000
Message-ID: <243967.patch.0e1c1dad5fb4@nixpkgs.nixlore.dev>
In-Reply-To: <243967@nixpkgs.nixlore.dev>
References: <243967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243967/commits/0e1c1dad5fb4bcd5410e4a1ff19c09ded249655e
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nanoemoji/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/nanoemoji/default.nix b/pkgs/tools/misc/nanoemoji/default.nix
index 0e584bc978aa..93817ff84798 100644
--- a/pkgs/tools/misc/nanoemoji/default.nix
+++ b/pkgs/tools/misc/nanoemoji/default.nix
@@ -60,7 +60,7 @@ python3.pkgs.buildPythonApplication rec {
 
   preCheck = ''
     # make sure the built binaries (nanoemoji/maximum_color) can be found by the test
-    export PATH="$out/bin:''${PATH}"
+    export PATH="$out/bin:$PATH"
   '';
 
   meta = with lib; {
