From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collision between multiple packages' LICENSE file
Date: Sat, 09 Sep 2023 17:07:35 +0000
Message-ID: <254265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254265
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing multiple packages that have a LICENSE file in their root directory, there is a collision that generates warning with NixOS but an error with home-manager.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add 2 packages (eg. `flutter` and `xmlformat`) to `environment.systemPackages` with NixOS or `home.packages` with home-manager
2. Rebuild the system
3. Watch it throw a warning or an error about a colliding LICENSE file

### Expected behavior
No warnings/errors

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Error line:
```
error: collision between `/nix/store/9gvw46bp813wg24ydl85swia0l6f6llj-xmlformat-1.04/LICENSE' and `/nix/store/kynlkmw6w70l7i1m6wxrrqzjsxm9jha7-flutter-wrapped-sdk-links/LICENSE'
```

### Notify maintainers
xmlformat: @grahamc
flutter: @gilice @lukegb 

### Metadata
```console
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.49, NixOS, 23.11 (Tapir), 23.11pre522946.0bffda19b8af`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-unstable"`
 - nixpkgs: `/home/gep/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254265
