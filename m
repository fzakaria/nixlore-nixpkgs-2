From: "Alexandre Esteves" <alexandre.fmp.esteves@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turbogit: fix libgit2 dependency
Date: Mon, 08 Nov 2021 13:09:42 +0000
Message-ID: <145068.patch.527c75d811ab@nixpkgs.nixlore.dev>
In-Reply-To: <145068@nixpkgs.nixlore.dev>
References: <145068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145068/commits/527c75d811abec9814216eeee9714faea01f97a4
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a5a068dae15..3ed4ba7700e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15322,7 +15322,9 @@ with pkgs;
 
   ttyd = callPackage ../servers/ttyd { };
 
-  turbogit = callPackage ../development/tools/turbogit { };
+  turbogit = callPackage ../development/tools/turbogit {
+    libgit2 = libgit2_1_1; # git2go only supports v1.1.x
+  };
 
   tweak = callPackage ../applications/editors/tweak { };
 
