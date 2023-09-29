From: "Auguste Baum" <52001167+augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst-lsp: set meta.mainProgram
Date: Fri, 29 Sep 2023 11:57:54 +0000
Message-ID: <258021.patch.3ad25700f30b@nixpkgs.nixlore.dev>
In-Reply-To: <258021@nixpkgs.nixlore.dev>
References: <258021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258021/commits/3ad25700f30bed47583756ec670e5e0ab97c1bbe
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is so for `getExe` to work without warnings.
---
 pkgs/development/tools/language-servers/typst-lsp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/language-servers/typst-lsp/default.nix b/pkgs/development/tools/language-servers/typst-lsp/default.nix
index b564449463a4..24d9dfcb0000 100644
--- a/pkgs/development/tools/language-servers/typst-lsp/default.nix
+++ b/pkgs/development/tools/language-servers/typst-lsp/default.nix
@@ -42,6 +42,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "A brand-new language server for Typst";
     homepage = "https://github.com/nvarner/typst-lsp";
+    mainProgram = "typst-lsp";
     changelog = "https://github.com/nvarner/typst-lsp/releases/tag/${src.rev}";
     license = with licenses; [ asl20 mit ];
     maintainers = with maintainers; [ figsoda GaetanLepage ];
