From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.09] vscode-extensions.ms-vscode.Go fails to download artifacts (404)
Date: Tue, 09 Mar 2021 23:21:35 +0000
Message-ID: <115646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115646
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I tried to install `vscode-extensions.ms-vscode.Go` from channel `nixos-20.09`. But nix can't fetch the package, afaik because the package was renamed to `golang.Go`. A fix for this seems to be already in `master` and `nixos-unstable`, and should be backported.

```
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
builder for '/nix/store/0ky76ca6947p3bavnn7y61yarxcnvzl7-ms-vscode-Go.zip.drv' failed with exit code 1; last 7 log lines:
  
  trying https://ms-vscode.gallery.vsassets.io/_apis/public/gallery/publisher/ms-vscode/extension/Go/0.11.7/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404 
  error: cannot download ms-vscode-Go.zip from any mirror
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
1 dependencies of derivation '/nix/store/aikp2cszld6qbv4y3jdbjzlk47xc7867-vscode-extension-ms-vscode-Go-0.11.7.drv' failed to build
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
1 dependencies of derivation '/nix/store/dqlvp9hjfai48bwayrz3x22cakkqgqyd-vscode-extensions.drv' failed to build
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
1 dependencies of derivation '/nix/store/sdddxawrj2hjqi6rf970lwa9xq7jj8rm-vscodium-with-extensions-1.51.1.drv' failed to build
error: --- Error ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ nix
1 dependencies of derivation '/nix/store/7a40n6i4dhbn3ldy9g85zq4jrzq9rpz1-system-path.drv' failed to build
```

**Expected behavior**
The attribute/package/alias should successfully download and install. Currently, it doesn't.

**Notify maintainers**
unknown

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.100, NixOS, 20.09.20210303.4d0ee90 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201201_5a6ddb3`
 - channels(root): `"nixos-20.09.3281.06b11191834"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - vscode-extensions.ms-vscode.Go
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115646
