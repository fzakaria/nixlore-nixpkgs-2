From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Tue, 17 Jan 2023 23:02:22 +0000
Message-ID: <176828.rc1072913161@nixpkgs.nixlore.dev>
In-Reply-To: <176828.rc1070671032@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.rc1070671032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1072913161
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
> @@ -207,19 +207,47 @@ let
> [...]
> +            '' else ''
> +                 ${if dev.fallbackToPassword then ''
> +                      echo "${dev.keyFile} is unavailable"
> +                      echo " - falling back to interactive password prompt"
> +                      do_open_passphrase
> +                 '' else "die"}
> +            ''}
> +        fi

@therishidesai actually I feel like this entire code block is overengineered. I think this would have done the trick much more easily (untested)

```patch
diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index bbdb26f975e..9ca26b44536 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -158,6 +158,13 @@ let
       wait_target "header" ${dev.header} || die "${dev.header} is unavailable"
     ''}
 
+    try_empty_passphrase() {
+        ${if dev.tryEmptyPassphrase then ''
+            echo " - trying empty passphrase..."
+            ${csopen} --key-file=/dev/null
+        '' else "return 1"}
+    }
+
     do_open_passphrase() {
         local passphrase
 
@@ -213,12 +220,16 @@ let
               ${optionalString (dev.keyFileSize != null) "--keyfile-size=${toString dev.keyFileSize}"} \
               ${optionalString (dev.keyFileOffset != null) "--keyfile-offset=${toString dev.keyFileOffset}"}
         else
-            ${if dev.fallbackToPassword then "echo" else "die"} "${dev.keyFile} is unavailable"
-            echo " - failing back to interactive password prompt"
-            do_open_passphrase
+            if ! try_empty_passphrase; then
+                ${if dev.fallbackToPassword then "echo" else "die"} "${dev.keyFile} is unavailable"
+                echo " - failing back to interactive password prompt"
+                do_open_passphrase
+            fi
         fi
         '' else ''
-        do_open_passphrase
+        if ! try_empty_passphrase; then
+            do_open_passphrase
+        fi
         ''}
     }
 

```
