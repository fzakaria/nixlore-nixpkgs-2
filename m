From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Tue, 01 Nov 2022 11:47:17 +0000
Message-ID: <192285.c1298399708@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1298399708
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated versions of `akkoma` and `pleroma-fe`:

```diff
diff --git a/pkgs/servers/akkoma/default.nix b/pkgs/servers/akkoma/default.nix
index 5fff455608a..9b3635cc3d2 100644
--- a/pkgs/servers/akkoma/default.nix
+++ b/pkgs/servers/akkoma/default.nix
@@ -1,7 +1,7 @@
 { lib
 , beamPackages
 , fetchFromGitea, fetchFromGitHub, fetchFromGitLab
-, cmake, file
+, cmake, file, libxcrypt
 , writeText
 , nixosTests
 , ...
@@ -9,14 +9,14 @@
 
 beamPackages.mixRelease rec {
   pname = "pleroma";
-  version = "3.2.0";
+  version = "3.3.1";
 
   src = fetchFromGitea {
     domain = "akkoma.dev";
     owner = "AkkomaGang";
     repo = "akkoma";
     rev = "v${version}";
-    hash = "sha256-dVWmqPan0trvoU6FsG/U7Aj2Z6KnxpZ3AlpaI00b1Qc=";
+    hash = "sha256-sdQki7/tiaDxdJRv3G95i/6TqP/UjyTLJdbptVGZSIA=";
   };
 
   postPatch = ''
@@ -65,6 +65,8 @@ beamPackages.mixRelease rec {
           sha256 = "sha256-ZYhZTe7cTITkl8DZ4z2IOlxTX5gnbJImu/lVJ2ZjR1o=";
         };
 
+        buildInputs = [ libxcrypt ];
+
         postInstall = ''
           mv $out/lib/erlang/lib/crypt-${version}/priv/{source,crypt}.so
         '';
diff --git a/pkgs/servers/akkoma/pleroma-fe/default.nix b/pkgs/servers/akkoma/pleroma-fe/default.nix
index abdf6fa629f..50795aa4055 100644
--- a/pkgs/servers/akkoma/pleroma-fe/default.nix
+++ b/pkgs/servers/akkoma/pleroma-fe/default.nix
@@ -7,19 +7,19 @@
 
 stdenv.mkDerivation rec {
   pname = "pleroma-fe";
-  version = "unstable-2022-09-10";
+  version = "unstable-2022-10-08";
 
   src = fetchFromGitea {
     domain = "akkoma.dev";
     owner = "AkkomaGang";
     repo = "pleroma-fe";
-    rev = "d7499a1f91fb5e4ec947445c566f8ae41cec6c72";
-    hash = "sha256-I+d+oTOTNaMPkk9vdFHhm/g8EtPTZnsWv8yPUa0uNHQ=";
+    rev = "c8c8d4082706802677beb0fb26073eeaaafce879";
+    hash = "sha256-TUppR+yaafWuYNm0x812IDdRxj4iXpcZtdHgqvIDgZc=";
   };
 
   offlineCache = fetchYarnDeps {
     yarnLock = src + "/yarn.lock";
-    hash = "sha256-UkSdVRqFp6bj7zz4ZRMD47tVpuS7x7F1MiEei+87kyg=";
+    hash = "sha256-EKlIJ2PfCvgE6b+VVgZo+xn1h+drZiNYqKenXOukLYI=";
   };
 
   nativeBuildInputs = [
```
