From: "Ali Caglayan" <alizter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coqPackages.coq-lsp: 0.1.6.1 for Coq 8.17
Date: Mon, 03 Apr 2023 19:53:46 +0000
Message-ID: <224523.patch.286c1d0dbf34@nixpkgs.nixlore.dev>
In-Reply-To: <224523@nixpkgs.nixlore.dev>
References: <224523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224523/commits/286c1d0dbf345b7f142ebccca8f7bd760438f3ce
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ali Caglayan <alizter@gmail.com>
---
 pkgs/development/coq-modules/coq-lsp/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/coq-lsp/default.nix b/pkgs/development/coq-modules/coq-lsp/default.nix
index e75171a94384..00a56496a2d7 100644
--- a/pkgs/development/coq-modules/coq-lsp/default.nix
+++ b/pkgs/development/coq-modules/coq-lsp/default.nix
@@ -8,10 +8,12 @@ mkCoqDerivation rec {
   useDune = true;
 
   release."0.1.6.1+8.16".sha256 = "sha256-aX8/pN4fVYaF7ZEPYfvYpEZLiQM++ZG1fAhiLftQ9Aw=";
+  release."0.1.6.1+8.17".sha256 = "sha256-je+OlKM7x3vYB36sl406GREAWB4ePmC0ewHS6rCmWfk=";
 
   inherit version;
   defaultVersion = with lib.versions; lib.switch coq.coq-version [
     { case = isEq "8.16"; out = "0.1.6.1+8.16"; }
+    { case = isEq "8.17"; out = "0.1.6.1+8.17"; }
   ] null;
 
   nativeBuildInputs = [ makeWrapper ];
@@ -30,7 +32,7 @@ mkCoqDerivation rec {
     description = "Language Server Protocol and VS Code Extension for Coq";
     homepage = "https://github.com/ejgallego/coq-lsp";
     changelog = "https://github.com/ejgallego/coq-lsp/blob/${defaultVersion}/CHANGES.md";
-    maintainers = with maintainers; [ marsam ];
+    maintainers = with maintainers; [ alizter marsam ];
     license = licenses.lgpl21Only;
   };
 }
