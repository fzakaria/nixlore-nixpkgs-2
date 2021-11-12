From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: Support sparse checkout
Date: Fri, 12 Nov 2021 13:53:49 +0000
Message-ID: <135881.rc748302952@nixpkgs.nixlore.dev>
In-Reply-To: <135881.rc744597267@nixpkgs.nixlore.dev>
References: <135881@nixpkgs.nixlore.dev> <135881.rc744597267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135881#discussion_r748302952
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -96,7 +98,7 @@ for arg; do
>          case $argfun in
>              set_*)
>                  var=${argfun#set_}
> -                eval $var=$arg
> +                eval $var="\"$arg\""

This is necessary because --sparse-checkout arg may contain "\n", without this change, the following test fails.

```
~/src/nixpkgs master* ⇣⇡
❯ git diff
diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index f940d10b2ae..be595e59b0c 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -98,7 +98,7 @@ for arg; do
         case $argfun in
             set_*)
                 var=${argfun#set_}
-                eval $var="\"$arg\""
+                eval $var=$arg
                 ;;
         esac
         argfun=""

~/src/nixpkgs master* ⇣⇡
❯ nix repl .
Welcome to Nix version 2.5pre20211007_844dd90. Type :? for help.

Loading '.'...
Added 15361 variables.

nix-repl> :b fetchgit.tests.sparseCheckout                    
error: builder for '/nix/store/cnh4q2g2vmxl6l4cjq28677hqdxrwxbx-nix-source-salted-bydqcp0cva5n.drv' failed with exit code 127;
       last 2 log lines:
       > exporting https://github.com/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/yw6ycpfg088q7jswqjgjj19724drl3ji-nix-source-salted-bydqcp0cva5n
       > /nix/store/k4wdi6yqznx8qww12v715sz46vd4p1jf-nix-prefetch-git: line 101: tests: command not found
       For full logs, run 'nix log /nix/store/cnh4q2g2vmxl6l4cjq28677hqdxrwxbx-nix-source-salted-bydqcp0cva5n.drv'.
```

The `tests` comes from:

```
    sparseCheckout = ''
      src
      tests
    '';
```

`eval` without quote leads to code injection.
