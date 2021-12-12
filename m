From: "fabifrank" <fabifrank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.skaffold hash mismatch
Date: Sun, 12 Dec 2021 08:54:37 +0000
Message-ID: <150388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150388
X-GitHub-Login: fabifrank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
skaffold can no longer be installed due to hash mismatch:
```
specified: sha256-+VnZoZhBooLue+82zOngij8PpH9/wtZkYiyfklHSpsQ=
got:    sha256-8Ye2eR9eB7oyYOo46OraOxfLOG/XphWJkk+xPzDthPU=
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. create `default.nix` with:
```
{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
        buildInputs = [
                pkgs.skaffold
        ];

}
```
2. run `nix-shell --pure`

### Expected behavior
nix-shell will install deps correctly and open a shell.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I believe it's because skaffold released 1.35.1 2 days ago and the hash in nix is 6 days ago.

### Notify maintainers
@r-ryantm tagging you as you've been the last to touch the file https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/skaffold/default.nix.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `XXX`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixpkgs-22.05pre337269.33582b3ee1d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150388
