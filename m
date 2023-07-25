From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twingate client: 1.0.60 -> 1.0.83
Date: Tue, 25 Jul 2023 18:03:25 +0000
Message-ID: <244164.c1650299812@nixpkgs.nixlore.dev>
In-Reply-To: <244164@nixpkgs.nixlore.dev>
References: <244164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244164#issuecomment-1650299812
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kranzes Could you please describe how did you get into this situation? 'cause I cann't reproduce

So it turns out the problem with `twingate` showing `1.0.60.47219` is because it just gets the version from the `twingated` currently running the the system (really silly design tbf...). But that still doesn't explain  why when I have `twingated` from this PR (`1.0.83+88994`) it shows `1.0.83+88917`.

```diff
diff --git a/pkgs/applications/networking/twingate/default.nix b/pkgs/applications/networking/twingate/default.nix
index c62893938bf..cd72539f77c 100644
--- a/pkgs/applications/networking/twingate/default.nix
+++ b/pkgs/applications/networking/twingate/default.nix
@@ -13,11 +13,11 @@

 stdenv.mkDerivation rec {
   pname = "twingate";
-  version = "1.0.60";
+  version = "1.0.83+88994";

   src = fetchurl {
-    url = "https://binaries.twingate.com/client/linux/DEB/${version}/twingate-amd64.deb";
-    sha256 = "b308c422af8a33ecd58e21a10a72c353351a189df67006e38d1ec029a93d5678";
+    url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
+    hash = "sha256-rPYjGSrjSNSdjMZRP0Gd7a9lRC+I06oOvZZEUEJ6s5k=";
   };

   buildInputs = [
```   
   
   
```
[kranzes@pongo ~/devel/nixpkgs]$ (master) nix eval .#twingate.version
"1.0.83+88994"
[kranzes@pongo ~/devel/nixpkgs]$ (master) NIXPKGS_ALLOW_UNFREE=1 nix build .#twingate --impure
[kranzes@pongo ~/devel/nixpkgs]$ (master) ./result/bin/twingated --version
1.0.83+88917
```
