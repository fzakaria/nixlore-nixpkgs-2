From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hashicorp.terraform: Init at 2.3.0
Date: Sun, 24 Jan 2021 15:40:46 +0000
Message-ID: <110505.c766369814@nixpkgs.nixlore.dev>
In-Reply-To: <110505@nixpkgs.nixlore.dev>
References: <110505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110505#issuecomment-766369814
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andyrichardson So had some time today and I figured it out. This is how I got it to work:

```nix
hashicorp.terraform = callPackage ./hashicorp-terraform {};
```

---

**default.nix**
```nix
{ lib, fetchurl, vscode-utils, terraform-ls }:

vscode-utils.buildVscodeMarketplaceExtension rec {
  mktplcRef = {
    name = "terraform";
    publisher = "hashicorp";
    version = "2.4.0";
  };

  vsix = fetchurl {
    name = "${mktplcRef.publisher}-${mktplcRef.name}.zip";
    url = "https://github.com/hashicorp/vscode-terraform/releases/download/v${mktplcRef.version}/terraform-${mktplcRef.version}.vsix";
    sha256 = "14waz0yv25f4l46y84px2g58qnawbzp1p24zrfjqlxmp99kx009n";
  };

  patches = [ ./fix-terraform-ls.patch ];

  postPatch = ''
    substituteInPlace out/extension.js --replace TERRAFORM-LS-PATH ${terraform-ls}/bin/terraform-ls
  '';

  meta = with lib; { 
    license = licenses.mit; 
  };
}
```

---

**fix-terraform-ls.patch**
```patch
diff --git a/out/extension.js b/out/extension.js
index 1de8aab..e2b3a3e 100644
--- a/out/extension.js
+++ b/out/extension.js
@@ -204,19 +204,7 @@ function pathToBinary() {
         if (!_pathToBinaryPromise) {
             let command = vscodeUtils_1.config('terraform').get('languageServer.pathToBinary');
             if (!command) { // Skip install/upgrade if user has set custom binary path
-                const installDir = `${extensionPath}/lsp`;
-                const installer = new languageServerInstaller_1.LanguageServerInstaller();
-                try {
-                    yield installer.install(installDir);
-                }
-                catch (err) {
-                    vscode.window.showErrorMessage(err);
-                    throw err;
-                }
-                finally {
-                    yield installer.cleanupZips(installDir);
-                }
-                command = `${installDir}/terraform-ls`;
+                command = 'TERRAFORM-LS-PATH';
             }
             _pathToBinaryPromise = Promise.resolve(command);
         }
```
