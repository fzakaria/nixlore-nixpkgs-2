From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: still pulls in zfsStable when enableUnstable
Date: Mon, 11 Jan 2021 15:02:52 +0000
Message-ID: <109001.c758007628@nixpkgs.nixlore.dev>
In-Reply-To: <109001@nixpkgs.nixlore.dev>
References: <109001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109001#issuecomment-758007628
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu @Mic92 

If you look at the definition of modules in the kernel packages, you have `zfs = zfsStable` (`all-packages.nix`).
Also, the actual `zfs` package is set to `zfsStable`, which will be pulled into various derivations (such as `grub`).
If you issue the test with `--show-trace`, you'll see that `boot.kernelPackages.kernel` is evaluated via `system.build.toplevel` and pulls in `zfsStable` regardless of `enableUnstable`.
So I went and looked at the `linuxPackages` again.
Right before `zfs = zfsStable` you find 
```
    inherit (callPackages ../os-specific/linux/zfs {
      configFile = "kernel";
      inherit kernel;
     }) zfsStable zfsUnstable;
```
`zfsStable` and `zfsUnstable` are both evaluated because of this!

So I went and removed `zfsStable` there and exchanged the other two references to `zfsStable` with `zfsUnstable` and :tada: , the test runs.
However, with all these changes, I have effectively gotten rid of `zfsStable` altogether, so the solution is not feasible.
But I think we can work with it from here...
I think the problem is that ZFS needs the kernel version and the kernel modules need ZFS. So this is almost like a chicken & egg problem that we need to untangle.

This is my diff:

```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5344a45157..d7fdde695cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17913,9 +17913,10 @@ in
     inherit (callPackages ../os-specific/linux/zfs {
       configFile = "kernel";
       inherit kernel;
-     }) zfsStable zfsUnstable;
+     }) zfsUnstable;

-     zfs = zfsStable;
+
+     zfs = zfsUnstable;

      can-isotp = callPackage ../os-specific/linux/can-isotp { };
   });
@@ -18604,7 +18605,7 @@ in
     configFile = "user";
   }) zfsStable zfsUnstable;

-  zfs = zfsStable;
+  zfs = zfsUnstable;

   ### DATA
```


Opinions?
