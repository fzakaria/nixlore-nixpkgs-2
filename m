From: "BBBSnowball" <BBBSnowball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Thu, 13 Jan 2022 03:05:04 +0000
Message-ID: <154308.c1011731309@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1011731309
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the diff for test 2:
```
--- -   2022-01-13 04:03:33.065587577 +0100
+++ /home/user/x/bison-3.8.2/tests/testsuite.dir/at-groups/2/stderr     2022-01-13 04:03:33.037317369 +0100                                                                                             
@@ -1,3 +1,3 @@                                                                                                                                                                                         
-bison: missing operand                                                                             
-Try 'bison --help' for more information.
+/nix/store/9vw0przkg1ggnwmcri31554l254pyg6d-bison-3.8.2/bin/bison: missing operand                 
+Try '/nix/store/9vw0przkg1ggnwmcri31554l254pyg6d-bison-3.8.2/bin/bison --help' for more information.
```

Could this be a qemu binfmt problem..?

```
[nix-shell:~/x/bison-3.8.2]$ /nix/store/9vw0przkg1ggnwmcri31554l254pyg6d-bison-3.8.2/bin/bison
/nix/store/9vw0przkg1ggnwmcri31554l254pyg6d-bison-3.8.2/bin/bison: missing operand                           # expected, called with full path
Try '/nix/store/9vw0przkg1ggnwmcri31554l254pyg6d-bison-3.8.2/bin/bison --help' for more information.

[nix-shell:~/x/bison-3.8.2]$ PATH=/nix/store/9vw0przkg1ggnwmcri31554l254pyg6d-bison-3.8.2/bin/ bison
/nix/store/9vw0przkg1ggnwmcri31554l254pyg6d-bison-3.8.2/bin/bison: missing operand                           # unexpected!
Try '/nix/store/9vw0przkg1ggnwmcri31554l254pyg6d-bison-3.8.2/bin/bison --help' for more information.

[nix-shell:~/x/bison-3.8.2]$ nix-shell -p bison
...

[nix-shell:~/x/bison-3.8.2]$ bison
bison: missing operand                           # works as expected with native binary
Try 'bison --help' for more information.
```
