From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openssh: improve scp filename printing with spaces
Date: Thu, 18 Nov 2021 23:58:27 +0000
Message-ID: <146562.patch.0185760f6d42@nixpkgs.nixlore.dev>
In-Reply-To: <146562@nixpkgs.nixlore.dev>
References: <146562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146562/commits/0185760f6d42fbf5014958d44bbd7164f8beb51c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index dc9273e5d6fb..ea3270eaed9a 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -42,6 +42,11 @@ stdenv.mkDerivation rec {
       url = "https://salsa.debian.org/ssh-team/openssh/-/raw/debian/1%258.7p1-2/debian/patches/mention-ssh-keygen-on-keychange.patch";
       sha256 = "sha256-K2IPgh2cGmZU3+bXFHgueBTw2SFtUFrdWKv7MJ5+ltc=";
     })
+    # improve scp filenames with spaces in verbose
+    (fetchpatch {
+      url = "https://salsa.debian.org/ssh-team/openssh/-/raw/debian/1%258.7p1-2/debian/patches/scp-quoting.patch";
+      sha256 = "sha256-oMHG9ELMQa+agA937QJKvj1HAkjmFaPMbxfRO34u09U=";
+    })
   ] ++ extraPatches;
 
   postPatch =
