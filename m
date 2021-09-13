From: "p3psi-boo" <p3psi-boo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libttng-ust: create compatibility symlink for powershell
Date: Mon, 13 Sep 2021 16:07:07 +0000
Message-ID: <136544.c918345807@nixpkgs.nixlore.dev>
In-Reply-To: <136544@nixpkgs.nixlore.dev>
References: <136544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136544#issuecomment-918345807
X-GitHub-Login: p3psi-boo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> Can this be fixed in powershell instead?

Yes

```diff
diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
index 5c082641e9f24..15ca1b2d910cb 100644
--- a/pkgs/shells/powershell/default.nix
+++ b/pkgs/shells/powershell/default.nix
@@ -15,7 +15,7 @@ let archString = if stdenv.isAarch64 then "arm64"
                      else if stdenv.isLinux then "LD_LIBRARY_PATH"
                      else throw "unsupported platform";
                      libraries = [ libunwind libuuid icu curl openssl_1_1 ] ++
-                       (if stdenv.isLinux then [ pam lttng-ust ] else [ darwin.Libsystem ]);
+                       (if stdenv.isLinux then [ pam ] else [ darwin.Libsystem ]);
 in
 stdenv.mkDerivation rec {
   pname = "powershell";
@@ -34,6 +34,9 @@ stdenv.mkDerivation rec {
   let
     ext = stdenv.hostPlatform.extensions.sharedLibrary;
   in ''
+    mkdir -p $out/lib
+    ln -s ${lttng-ust}/lib/liblttng-ust.so.1 $out/lib/liblttng-ust.so.0
+
     pslibs=$out/share/powershell
     mkdir -p $pslibs
 
@@ -69,7 +72,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Powerful cross-platform (Windows, Linux, and macOS) shell and scripting language based on .NET";
     homepage = "https://github.com/PowerShell/PowerShell";
-    maintainers = with maintainers; [ yrashk srgom ];
+    maintainers = with maintainers; [ yrashk srgom p3psi ];
     platforms = [ "x86_64-darwin" "x86_64-linux" "aarch64-linux"];
     license = with licenses; [ mit ];
   };
```

https://github.com/p3psi-boo/nixpkgs/commit/549311a6d19ea2e0a0572169f7637d93673467eb
