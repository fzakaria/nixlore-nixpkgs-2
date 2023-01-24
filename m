From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failure installing the `ruff` extension for VSCode
Date: Tue, 24 Jan 2023 10:30:17 +0000
Message-ID: <212409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212409
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
I'm trying to install VSCode with [this extension](https://marketplace.visualstudio.com/items?itemName=charliermarsh.ruff):
```nix
  (vscode-with-extensions.override {
    vscodeExtensions = pkgs.vscode-utils.extensionsFromVscodeMarketplace [
      {
        name = "ruff";
        publisher = "charliermash";
        version = "2023.5.10190053";
        sha256 = "sha256-Da9Anme6eoKLlkdYaeLFDXx0aQgrtepuUnw2jEPXCVr=";
      }
    ];
  })
```
The `sha256` is wrong, but the installation fails already at downloading the extension from the marketplace.

### Build log
```
error: builder for '/nix/store/kfbixs9jjmcslzhlv36f306gqjq37577-charliermash-ruff.zip.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://charliermash.gallery.vsassets.io/_apis/public/gallery/publisher/charliermash/extension/ruff/2023.5.10190053/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   315    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download charliermash-ruff.zip from any mirror
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3, NixOS, 23.05 (Stoat), 23.05.20230105.a518c77`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/store/bkxnsyy1bdr7rl2ll5icc10crspwqqxj-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212409
