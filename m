From: "CedricFinance" <CedricFinance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: eamodio.gitlens can't load icons
Date: Sat, 13 May 2023 21:52:02 +0000
Message-ID: <218031.c1546756782@nixpkgs.nixlore.dev>
In-Reply-To: <218031@nixpkgs.nixlore.dev>
References: <218031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218031#issuecomment-1546756782
X-GitHub-Login: CedricFinance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VScode only allows files to be loaded from certain root folders ([source](https://github.com/microsoft/vscode/blob/main/src/vs/platform/protocol/electron-main/protocolMainService.ts#L36)).

```
// Define an initial set of roots we allow loading from
// - appRoot	: all files installed as part of the app
// - extensions : all files shipped from extensions
// - storage    : all files in global and workspace storage (https://github.com/microsoft/vscode/issues/116735)
```

On NixOS, the extensionsDir is in the Nix store with links to the different extensions (also in the Nix store).

This issue is that the extensions tries to load the file from the extension's folder directly (`/nix/store/wls3y80nfld9hln166zw0b1rhssj5wyk-vscode-extension-eamodio-gitlens-2022.12.604`) and not from the extensions folder (something like `/nix/store/xxxxx-vscode-extensions`).

If the path of the font is `/nix/store/xxxxx-vscode-extensions/share/vscode/extensions/eamodio.gitlens/dist/glicons.woff2`, it should work (`/nix/store/xxxxx-vscode-extensions` must be in the authorised folders whereas `/nix/store/wls3y80nfld9hln166zw0b1rhssj5wyk-vscode-extension-eamodio-gitlens-2022.12.604` isn't).
