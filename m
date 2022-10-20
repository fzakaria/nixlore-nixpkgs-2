From: "Et7f3" <elie.brami@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-review: Use gitMinimal instead of git to reduce download size
Date: Thu, 20 Oct 2022 23:29:08 +0000
Message-ID: <196991.patch.190968b49b36@nixpkgs.nixlore.dev>
In-Reply-To: <196991@nixpkgs.nixlore.dev>
References: <196991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196991/commits/190968b49b362af1258029dd75e301fbadd8ffca
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nixpkgs-review/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nixpkgs-review/default.nix b/pkgs/tools/package-management/nixpkgs-review/default.nix
index e65d28a6af9b..47b4a0e1d9c2 100644
--- a/pkgs/tools/package-management/nixpkgs-review/default.nix
+++ b/pkgs/tools/package-management/nixpkgs-review/default.nix
@@ -4,7 +4,7 @@
 
 , bubblewrap
 , cacert
-, git
+, gitMinimal
 , nix
 
 , withSandboxSupport ? false
@@ -23,7 +23,7 @@ python3.pkgs.buildPythonApplication rec {
 
   makeWrapperArgs =
     let
-      binPath = [ nix git ] ++ lib.optional withSandboxSupport bubblewrap;
+      binPath = [ nix gitMinimal ] ++ lib.optional withSandboxSupport bubblewrap;
     in
     [
       "--prefix PATH : ${lib.makeBinPath binPath}"
