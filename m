From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc10: build is not deterministic
Date: Fri, 12 Feb 2021 00:19:17 +0000
Message-ID: <108475.c777883356@nixpkgs.nixlore.dev>
In-Reply-To: <108475@nixpkgs.nixlore.dev>
References: <108475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108475#issuecomment-777883356
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used two machines:
  - AMD Ryzen 7 2700
    kernel 5.10.15
    hostname vic
  - Intel(R) Core(TM) i5-7200U
    kernel 5.8.8
    hostname khany

With this applied:
```
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bef22c21e98..3b1d569c16e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9870,7 +9870,7 @@ in
     inherit noSysDirs;

     # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
-    profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
+    profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64) && false);

     enableLTO = !stdenv.isi686;
```
Ran the build on both.

`--check` works (on the ryzen machine):
```
$ nix-build /nix/store/s38g8pp7fwfca25h1r44sx9vzgi0pjr9-gcc-10.2.0.drv --check --keep-failed
$ echo $?
0
```

After building on two different machines, got twice the same result:
```
[baloo@vic:~]$ nix-store --export /nix/store/4ivj91llaggp50pf19wwifjy4xzcpjr1-gcc-10.2.0 | md5sum -
ae2f324fc62893aa954741e75cb27051  -
[baloo@khany:~]$ nix-store --export /nix/store/4ivj91llaggp50pf19wwifjy4xzcpjr1-gcc-10.2.0 | md5sum -
ae2f324fc62893aa954741e75cb27051  -
```

Admittedly, the patch is blunt and need to be refined, but could it just be the `profiledbootstrap`?
