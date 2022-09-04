From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xprompt: fix cross-compilation
Date: Sun, 04 Sep 2022 17:48:19 +0000
Message-ID: <189751.patch.8b95a9d56078@nixpkgs.nixlore.dev>
In-Reply-To: <189751@nixpkgs.nixlore.dev>
References: <189751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189751/commits/8b95a9d56078f7934c9945598a6abdd9a7009fe8
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xprompt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/xprompt/default.nix b/pkgs/tools/X11/xprompt/default.nix
index 69149b3889b8..e8633d1eb383 100644
--- a/pkgs/tools/X11/xprompt/default.nix
+++ b/pkgs/tools/X11/xprompt/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     in
     optionalString (conf != null) "cp ${configFile} config.h";
 
-  makeFlags = [ "PREFIX=$(out)" ];
+  makeFlags = [ "CC:=$(CC)" "PREFIX=$(out)" ];
 
   passthru.updateScript = nix-update-script {
     attrPath = pname;
