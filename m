From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2021-09-17
Date: Wed, 22 Sep 2021 09:29:18 +0000
Message-ID: <138268.c924749755@nixpkgs.nixlore.dev>
In-Reply-To: <138268@nixpkgs.nixlore.dev>
References: <138268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138268#issuecomment-924749755
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada The issue occurs on 2fdb8597162d722e302fe43c3a80ecfe1670616c, after applying d43df749ac4779cdb3f53146c8c1ef66b4f33e33. Looks like my GNU objcopy fix was bogus and objcopy is borking the libs.

Here is a particularly egregious hack to make netbsd.install build:
```diff
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -188,8 +188,6 @@ in lib.makeScopeWithSplicing
       bsdSetupHook netbsdSetupHook
       makeMinimal
       rsync
-    ] ++ lib.optionals stdenv.buildPlatform.isDarwin [
-      buildPackages.binutils
     ];
 
     buildInputs = with self; commonDeps;
@@ -204,6 +202,8 @@ in lib.makeScopeWithSplicing
       "TSORT=cat"
       # Can't process man pages yet
       "MKSHARE=no"
+    ] ++ lib.optionals stdenv.buildPlatform.isDarwin [
+      "OBJCOPY=echo" # TODO reenable symbol stripping on darwin
     ];
     RENAME = "-D";
```
