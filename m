From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poetry2nix: translate hashes to sha256
Date: Thu, 04 Jun 2020 16:56:54 +0000
Message-ID: <89490.patch.64223c86ac5c@nixpkgs.nixlore.dev>
In-Reply-To: <89490@nixpkgs.nixlore.dev>
References: <89490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89490/commits/64223c86ac5c9bc6d8c940fdb2be576fcc64b64e
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8d705d9f116a20d73a992380303c6e230c5cb857)
---
 pkgs/development/tools/poetry2nix/poetry2nix/lib.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/lib.nix b/pkgs/development/tools/poetry2nix/poetry2nix/lib.nix
index f4497afb8bc9..e5c4aa8d1c1d 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/lib.nix
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/lib.nix
@@ -82,7 +82,7 @@ let
     { pname, file, hash, kind }:
       pkgs.fetchurl {
         url = "https://files.pythonhosted.org/packages/${kind}/${lib.toLower (builtins.substring 0 1 file)}/${pname}/${file}";
-        inherit hash;
+        sha256 = builtins.elemAt (builtins.match "sha256:(.*)" hash) 0; # nix 2.0 backwards compatibility.
       }
   );
 
