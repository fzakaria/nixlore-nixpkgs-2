From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode fails to download
Date: Wed, 08 Sep 2021 02:34:40 +0000
Message-ID: <137057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137057
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On nixos-21.05 vscode fails to download. It hangs forever. Notice in the screen shot that it's not looking for a particular file to download, just a path. On master this line probably needs the `tar.gz` file specified at the end of the url https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscode.nix#L36

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run the following: `NIXPKGS_ALLOW_UNFREE=1 nix-shell -p vscode`

### Expected behavior
vscode should install

### Screenshots
![image](https://user-images.githubusercontent.com/4325700/132436692-23031bef-a560-4f76-be19-a6b5cdb13355.png)

### Additional context
Add any other context about the problem here.

### Notify maintainers

@eadwu @synthetica @maxeaubrey

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.61, NixOS, 21.05.2873.6bfe71f2a4e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `"nixos-21.05.2981.1e5c35dfbc8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137057
