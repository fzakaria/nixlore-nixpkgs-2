From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --install-bootloader does not reinstall the bootloader
Date: Sun, 31 Oct 2021 16:27:11 +0000
Message-ID: <144007.c955745053@nixpkgs.nixlore.dev>
In-Reply-To: <144007@nixpkgs.nixlore.dev>
References: <144007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144007#issuecomment-955745053
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 198a6eae600..6928a4734bb 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -127,7 +127,7 @@ while [ "$#" -gt 0 ]; do
 done
 
 if [ -n "$SUDO_USER" ]; then
-    maybeSudo=(sudo --)
+    maybeSudo=(sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER --)
 fi
 
 if [ -z "$buildHost" -a -n "$targetHost" ]; then
```
That will fix the issue for local builds. I'm not sure if `maybeSudo` also needs to be changed when `--use-remote-sudo` is set and have to way to test it at the moment.
