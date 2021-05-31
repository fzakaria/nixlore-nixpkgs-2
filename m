From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.B4dM4n.vscode-nixpkgs-fmt: fix
Date: Mon, 31 May 2021 06:27:36 +0000
Message-ID: <125021.c851222842@nixpkgs.nixlore.dev>
In-Reply-To: <125021@nixpkgs.nixlore.dev>
References: <125021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125021#issuecomment-851222842
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does this affect the build?

I don't see any reference to nixpkgs-fmt:

```
$ grep -R nixpkgs-fmt /nix/store/vldka6b38dc18gf8wa9vd42s3cpj1chy-vscode-extension-B4dM4n-nixpkgs-fmt-0.0.1/share/vscode/extensions/B4dM4n.nixpkgs-fmt/
/nix/store/vldka6b38dc18gf8wa9vd42s3cpj1chy-vscode-extension-B4dM4n-nixpkgs-fmt-0.0.1/share/vscode/extensions/B4dM4n.nixpkgs-fmt/README.md:# nixpkgs-fmt
/nix/store/vldka6b38dc18gf8wa9vd42s3cpj1chy-vscode-extension-B4dM4n-nixpkgs-fmt-0.0.1/share/vscode/extensions/B4dM4n.nixpkgs-fmt/README.md:Format nix files with nixpkgs-fmt.
/nix/store/vldka6b38dc18gf8wa9vd42s3cpj1chy-vscode-extension-B4dM4n-nixpkgs-fmt-0.0.1/share/vscode/extensions/B4dM4n.nixpkgs-fmt/package.json:  "name": "nixpkgs-fmt",
/nix/store/vldka6b38dc18gf8wa9vd42s3cpj1chy-vscode-extension-B4dM4n-nixpkgs-fmt-0.0.1/share/vscode/extensions/B4dM4n.nixpkgs-fmt/package.json:  "displayName": "nixpkgs-fmt",
/nix/store/vldka6b38dc18gf8wa9vd42s3cpj1chy-vscode-extension-B4dM4n-nixpkgs-fmt-0.0.1/share/vscode/extensions/B4dM4n.nixpkgs-fmt/package.json:  "description": "Format nix files with nixpkgs-fmt",
/nix/store/vldka6b38dc18gf8wa9vd42s3cpj1chy-vscode-extension-B4dM4n-nixpkgs-fmt-0.0.1/share/vscode/extensions/B4dM4n.nixpkgs-fmt/package.json:    "url": "https://github.com/B4dM4n/vscode-nixpkgs-fmt"
/nix/store/vldka6b38dc18gf8wa9vd42s3cpj1chy-vscode-extension-B4dM4n-nixpkgs-fmt-0.0.1/share/vscode/extensions/B4dM4n.nixpkgs-fmt/package.json:      "title": "nixpkgs-fmt",
/nix/store/vldka6b38dc18gf8wa9vd42s3cpj1chy-vscode-extension-B4dM4n-nixpkgs-fmt-0.0.1/share/vscode/extensions/B4dM4n.nixpkgs-fmt/package.json:        "nixpkgs-fmt.path": {
/nix/store/vldka6b38dc18gf8wa9vd42s3cpj1chy-vscode-extension-B4dM4n-nixpkgs-fmt-0.0.1/share/vscode/extensions/B4dM4n.nixpkgs-fmt/package.json:          "default": "nixpkgs-fmt",
/nix/store/vldka6b38dc18gf8wa9vd42s3cpj1chy-vscode-extension-B4dM4n-nixpkgs-fmt-0.0.1/share/vscode/extensions/B4dM4n.nixpkgs-fmt/package.json:          "description": "Path to the nixpkgs-fmt executable."
/nix/store/vldka6b38dc18gf8wa9vd42s3cpj1chy-vscode-extension-B4dM4n-nixpkgs-fmt-0.0.1/share/vscode/extensions/B4dM4n.nixpkgs-fmt/dist/extension.js:module.exports=function(e){var t={};function n(r){if(t[r])return t[r].exports;var o=t[r]={i:r,l:!1,exports:{}};return e[r].call(o.exports,o,o.exports,n),o.l=!0,o.exports}return n.m=e,n.c=t,n.d=function(e,t,r){n.o(e,t)||Object.defineProperty(e,t,{enumerable:!0,get:r})},n.r=function(e){"undefined"!=typeof Symbol&&Symbol.toStringTag&&Object.defineProperty(e,Symbol.toStringTag,{value:"Module"}),Object.defineProperty(e,"__esModule",{value:!0})},n.t=function(e,t){if(1&t&&(e=n(e)),8&t)return e;if(4&t&&"object"==typeof e&&e&&e.__esModule)return e;var r=Object.create(null);if(n.r(r),Object.defineProperty(r,"default",{enumerable:!0,value:e}),2&t&&"string"!=typeof e)for(var o in e)n.d(r,o,function(t){return e[t]}.bind(null,o));return r},n.n=function(e){var t=e&&e.__esModule?function(){return e.default}:function(){return e};return n.d(t,"a",t),t},n.o=function(e,t){return Object.prototype.hasOwnProperty.call(e,t)},n.p="",n(n.s=0)}([function(e,t,n){"use strict";Object.defineProperty(t,"__esModule",{value:!0}),t.deactivate=t.activate=void 0;const r=n(1),o=n(2);t.activate=function(e){e.subscriptions.push(r.languages.registerDocumentFormattingEditProvider("nix",{provideDocumentFormattingEdits:(e,t,n)=>{const i=new r.Range(0,0,e.lineCount,0),u=r.workspace.getConfiguration("nixpkgs-fmt");try{const t=o.execFileSync(u.path,{input:e.getText()});return[r.TextEdit.replace(i,t.toString())]}catch(e){r.window.showErrorMessage("nixpkgs-fmt failed: "+e)}}}))},t.deactivate=function(){}},function(e,t){e.exports=require("vscode")},function(e,t){e.exports=require("child_process")}]);
```
