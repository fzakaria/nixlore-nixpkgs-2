From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dtrx: define postPatch instead of patchPhase
Date: Thu, 13 Apr 2023 00:27:56 +0000
Message-ID: <225953.patch.6c011046e48c@nixpkgs.nixlore.dev>
In-Reply-To: <225953@nixpkgs.nixlore.dev>
References: <225953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225953/commits/6c011046e48c11a212f2546cb0bad681326bf609
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/compression/dtrx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/dtrx/default.nix b/pkgs/tools/compression/dtrx/default.nix
index 5506bc766c88..5a32db7c050e 100644
--- a/pkgs/tools/compression/dtrx/default.nix
+++ b/pkgs/tools/compression/dtrx/default.nix
@@ -31,7 +31,7 @@ python3Packages.buildPythonApplication rec {
   };
 
   # https://github.com/dtrx-py/dtrx/issues/45
-  patchPhase = ''
+  postPatch = ''
     sed -i "s/platform==unsupported/# platform==unsupported/" setup.cfg
   '';
 
