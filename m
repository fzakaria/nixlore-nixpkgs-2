From: "jakehamilton" <jakehamilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: Fails to register service workers breaking web views
Date: Wed, 24 Aug 2022 21:12:09 +0000
Message-ID: <188222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188222
X-GitHub-Login: jakehamilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running VS Code results in an error any time it tries to render a web view. This breaks core
functionality such as release notes, extensions pages/panels.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Run the following commands.
```bash
export NIX_ALLOW_UNFREE=1

nix run --impure nixpkgs#vscode
```
2. See any webview fail to load. This can be the release notes or any extension's page.

### Expected behavior

VS Code webviews work and can display their contents.

### Screenshots

https://user-images.githubusercontent.com/7005773/186522655-ae2332d7-b0bc-4035-9da8-f00ca49e17ed.png

The error text:
```
Error loading webview: Error: Could not register service workers: InvalidStateError: Failed to register a ServiceWorker: The document is in an invalid state..
```
### Additional context

I have not noticed this problem on my NixOS systems, but it appears to be a problem on macOS.

### Notify maintainers

@eadwu @Synthetica9 @maxeaubrey @bobby285271

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.1`
 - channels(jhamilton7): `"darwin, home-manager, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188222
