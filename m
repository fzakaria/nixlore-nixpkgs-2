From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-python.python: fix failing autoPatchelfHook
Date: Wed, 13 Oct 2021 21:40:16 +0000
Message-ID: <141577.patch.8c625efd9c03@nixpkgs.nixlore.dev>
In-Reply-To: <141577@nixpkgs.nixlore.dev>
References: <141577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141577/commits/8c625efd9c03227be057acc820fdb49498123380
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/python/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
index 89950a51598c..b473059704f0 100644
--- a/pkgs/misc/vscode-extensions/python/default.nix
+++ b/pkgs/misc/vscode-extensions/python/default.nix
@@ -82,6 +82,9 @@ in vscode-utils.buildVscodeMarketplaceExtension rec {
     cp -R --no-preserve=ownership ${languageServer}/* "$out/$installPrefix/languageServer.${languageServer.version}"
     chmod -R +wx "$out/$installPrefix/languageServer.${languageServer.version}"
 
+    patchelf "$out/$installPrefix/languageServer.${languageServer.version}/libcoreclrtraceptprovider.so" \
+      --replace-needed liblttng-ust.so.0 liblttng-ust.so
+
     patchPythonScript "$out/$installPrefix/pythonFiles/lib/python/isort/main.py"
   '';
 
