From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] coq: clean-up leftover substituteInPlace
Date: Tue, 29 Jun 2021 09:07:49 +0000
Message-ID: <128603.patch.b357f1367a4f@nixpkgs.nixlore.dev>
In-Reply-To: <128603@nixpkgs.nixlore.dev>
References: <128603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128603/commits/b357f1367a4f94812e703cfeeb7cab626890cdf0
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/bin/uname didn't appear in configure since Coq 8.5.
---
 pkgs/applications/science/logic/coq/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
index 56f5784f68d0..08d08d0d176e 100644
--- a/pkgs/applications/science/logic/coq/default.nix
+++ b/pkgs/applications/science/logic/coq/default.nix
@@ -135,7 +135,6 @@ self = stdenv.mkDerivation {
   postPatch = ''
     UNAME=$(type -tp uname)
     RM=$(type -tp rm)
-    substituteInPlace configure --replace "/bin/uname" "$UNAME"
     substituteInPlace tools/beautify-archive --replace "/bin/rm" "$RM"
     substituteInPlace configure.ml --replace '"md5 -q"' '"md5sum"'
     ${csdpPatch}
