From: "ramirez7" <ramirez7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "SSL peer certificate or SSH remote key was not OK" after tweaking binary cache settings
Date: Sun, 06 Aug 2023 20:33:03 +0000
Message-ID: <247574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247574
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I recently tweaked my IOHK cache settings:
```diff
diff --git a/common/iohk-hydra.nix b/common/iohk-hydra.nix
index 2e3ba38..a89d245 100644
--- a/common/iohk-hydra.nix
+++ b/common/iohk-hydra.nix
@@ -2,8 +2,8 @@
   # Binary Cache for Haskell.nix
   nix = {
     settings = {
-      trusted-substituters = [
-        "https://hydra.iohk.io"
+      substituters = [
+        "https://cache.log.io"
       ];
       trusted-public-keys = [
         "hydra.iohk.io:f/Ea+s+dFdN+3Y/G+FDgSq+a5NEWhJGzdjvKNGv0/EQ="
```
This cache had worked in the past, but now I am getting this error when attempting to use it:
```
warning: error: unable to download 'https://cache.log.io/nix-cache-info': SSL peer certificate or SSH remote key was not OK (60); retrying in 278 ms
warning: error: unable to download 'https://cache.log.io/nix-cache-info': SSL peer certificate or SSH remote key was not OK (60); retrying in 521 ms
warning: error: unable to download 'https://cache.log.io/nix-cache-info': SSL peer certificate or SSH remote key was not OK (60); retrying in 1158 ms
warning: error: unable to download 'https://cache.log.io/nix-cache-info': SSL peer certificate or SSH remote key was not OK (60); retrying in 2617 ms
```
Aside from this change, the only other thing I've done since the last time the cache worked was bump my `nixos-unstable` ahead and use the non-deprecated Nix settings names.

### Steps To Reproduce

I'm not sure.

### Expected behavior

Cache should work.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.41, NixOS, 23.11 (Tapir)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247574
