From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] stdenv: add pkgsWithTools to make-bootstrap-tools
Date: Wed, 13 Oct 2021 03:39:08 +0000
Message-ID: <141448.patch.c550f2fa05fe@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/c550f2fa05fe3be5b46ffed2910d6c1f878e9f6b
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 1e11902461d5..55e918337ee8 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -314,4 +314,9 @@ in with pkgs; rec {
       make install
     '';
   };
+
+  # Get an instance of nixpkgs with these tools
+  pkgsWithTools = import nixpkgs {
+    inherit localSystem crossSystem bootstrapFiles;
+  };
 }
