From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: debug output is unreproducible
Date: Sat, 22 Apr 2023 18:55:35 +0000
Message-ID: <201143.c1518730653@nixpkgs.nixlore.dev>
In-Reply-To: <201143@nixpkgs.nixlore.dev>
References: <201143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201143#issuecomment-1518730653
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so, both /nix/store/07bws5lfvgz0a6psxbyhzzz0sbrnqdab-grub-2.06/lib/grub/i386-pc/kernel.img and /nix/store/07bws5lfvgz0a6psxbyhzzz0sbrnqdab-grub-2.06/lib/grub/i386-pc/kernel.exec have the same build id (02cf30971fcd392b489a3449e75101961d017adc). My guess is we need something like:
```
diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
index ca651b4393a..516a22ab143 100644
--- a/pkgs/build-support/setup-hooks/separate-debug-info.sh
+++ b/pkgs/build-support/setup-hooks/separate-debug-info.sh
@@ -41,5 +41,5 @@ _separateDebugInfo() {
             # Also a create a symlink <original-name>.debug.
             ln -sfn ".build-id/${id:0:2}/${id:2}.debug" "$dst/../$(basename "$i")"
         ) || rmdir -p "$dst/${id:0:2}"
-    done < <(find "$prefix" -type f -print0)
+    done < <(find "$prefix" -type f -print0 | sort)
 }
```
... and maybe print a warning in this case
