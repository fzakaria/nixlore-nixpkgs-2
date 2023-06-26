From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsl-vpnkit: init at 0.4.1
Date: Mon, 26 Jun 2023 13:15:12 +0000
Message-ID: <238702.rc1242175155@nixpkgs.nixlore.dev>
In-Reply-To: <238702.rc1235278383@nixpkgs.nixlore.dev>
References: <238702@nixpkgs.nixlore.dev> <238702.rc1235278383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238702#discussion_r1242175155
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wsl-vpnkit/default.nix b/pkgs/tools/networking/wsl-vpnkit/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, iputils
> +, wget
> +}:
> +
> +let
> +  version = "0.4.1";
> +  gvproxyCross = gvproxy.overrideAttrs (_: {
> +    buildPhase = "make cross qemu-wrapper vm";

I'm not sure, perhaps, I just checked what was publishing those binaries on their releases and it seems to be that command. Because `wsl-vpnkit` was using it from there.

Actually we only need the Windows binary, the vm can be used from the standard gvproxy.

For example this works as well (note this package is from my local packages, hence the strange diff):
```patch
diff --git a/packages/wsl-vpnkit/default.nix b/packages/wsl-vpnkit/default.nix
index 807295c..ace87ad 100644
--- a/packages/wsl-vpnkit/default.nix
+++ b/packages/wsl-vpnkit/default.nix
@@ -12,8 +12,10 @@
   iputils,
   wget,
 }: let
-  gvproxyCross = gvproxy.overrideAttrs (_: {
-    buildPhase = "make cross qemu-wrapper vm";
+  gvproxyWin = gvproxy.overrideAttrs (_: {
+    buildPhase = ''
+      GOARCH=amd64 GOOS=windows go build -ldflags '-s -w' -o bin/gvproxy-windows.exe ./cmd/gvproxy
+    '';
   });
 in
   stdenv.mkDerivation rec {
@@ -31,8 +33,8 @@ in

     postPatch = ''
       substituteInPlace wsl-vpnkit \
-        --replace "/app/wsl-vm" "${gvproxyCross}/bin/vm" \
-        --replace "/app/wsl-gvproxy.exe" "${gvproxyCross}/bin/gvproxy-windows.exe"
+        --replace "/app/wsl-vm" "${gvproxy}/bin/vm" \
+        --replace "/app/wsl-gvproxy.exe" "${gvproxyWin}/bin/gvproxy-windows.exe"
     '';

     installPhase = ''
```
