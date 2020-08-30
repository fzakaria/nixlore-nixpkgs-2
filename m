From: "fnlaai" <34616952+fnlaai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make slstatus able to patch from diff
Date: Sun, 30 Aug 2020 12:12:45 +0000
Message-ID: <96675.patch.46b81a1fca3f@nixpkgs.nixlore.dev>
In-Reply-To: <96675@nixpkgs.nixlore.dev>
References: <96675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96675/commits/46b81a1fca3f726e40d3bcf2fe194615a67a2c5d
X-GitHub-Login: ahdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make slstatus able to patch from diff
---
 pkgs/applications/misc/slstatus/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/slstatus/default.nix b/pkgs/applications/misc/slstatus/default.nix
index 6adf24f617c9..b3ad5e6baf98 100644
--- a/pkgs/applications/misc/slstatus/default.nix
+++ b/pkgs/applications/misc/slstatus/default.nix
@@ -12,11 +12,11 @@ stdenv.mkDerivation rec {
     sha256 = "0kayyhpmppybhwndxgabw48wsk9v8x9xdb05xrly9szkw3jbvgw4";
   };
 
-  configFile = optionalString (conf!=null) (writeText "config.def.h" conf);
-  preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";
-
   inherit patches;
 
+  configFile = optionalString (conf!=null) (writeText "config.def.h" conf);
+  postPatch = optionalString (conf!=null) "cp ${configFile} config.def.h";
+  
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ libX11 ];
 
