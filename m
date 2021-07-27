From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: fix build for Insiders
Date: Tue, 27 Jul 2021 01:53:54 +0000
Message-ID: <131635.patch.6c3faeb99f7b@nixpkgs.nixlore.dev>
In-Reply-To: <131635@nixpkgs.nixlore.dev>
References: <131635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131635/commits/6c3faeb99f7b8f1794ec1981d0ad5205c3192bcf
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscode.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
index 23af04462ba4..ebedbb62b68a 100644
--- a/pkgs/applications/editors/vscode/vscode.nix
+++ b/pkgs/applications/editors/vscode/vscode.nix
@@ -27,7 +27,7 @@ in
     version = "1.58.2";
     pname = "vscode";
 
-    sourceExecutableName = "code";
+    sourceExecutableName = executableName;
     executableName = "code" + lib.optionalString isInsiders "-insiders";
     longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
     shortName = "Code" + lib.optionalString isInsiders " - Insiders";
