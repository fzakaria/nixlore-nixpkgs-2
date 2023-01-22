From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] singularity: use buildGoModule
Date: Sun, 22 Jan 2023 12:13:39 +0000
Message-ID: <212097.patch.b26c9b294a1f@nixpkgs.nixlore.dev>
In-Reply-To: <212097@nixpkgs.nixlore.dev>
References: <212097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212097/commits/b26c9b294a1f91fb96b591fdfa230bf304a12d56
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/singularity/default.nix    | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/default.nix b/pkgs/applications/virtualization/singularity/default.nix
index 5ec5b19ce042..0056432ebaa7 100644
--- a/pkgs/applications/virtualization/singularity/default.nix
+++ b/pkgs/applications/virtualization/singularity/default.nix
@@ -9,33 +9,33 @@
 , makeWrapper
 , cryptsetup
 , squashfsTools
-, buildGoPackage}:
+, buildGoModule
+}:
 
-with lib;
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "singularity";
   version = "3.8.7";
 
   src = fetchurl {
-    url = "https://github.com/hpcng/singularity/releases/download/v${version}/singularity-${version}.tar.gz";
-    sha256 = "sha256-Myny5YP4SoNDyywDgKHWy86vrn0eYztcvK33FD6shZs=";
+    url = "https://github.com/apptainer/singularity/releases/download/v${version}/singularity-${version}.tar.gz";
+    hash = "sha256-Myny5YP4SoNDyywDgKHWy86vrn0eYztcvK33FD6shZs=";
   };
 
-  goPackagePath = "github.com/sylabs/singularity";
-
-  buildInputs = [ gpgme openssl libuuid ];
-  nativeBuildInputs = [ util-linux which makeWrapper cryptsetup ];
-  propagatedBuildInputs = [ coreutils squashfsTools ];
+  vendorHash = null;
 
   postPatch = ''
     substituteInPlace internal/pkg/build/files/copy.go \
       --replace /bin/cp ${coreutils}/bin/cp
   '';
 
-  postConfigure = ''
-    cd go/src/github.com/sylabs/singularity
+  buildInputs = [ gpgme openssl libuuid ];
+  nativeBuildInputs = [ util-linux which makeWrapper cryptsetup ];
+  propagatedBuildInputs = [ coreutils squashfsTools ];
 
+  ldflags = [ "-s" "-w" ];
+
+  postConfigure = ''
     patchShebangs .
     sed -i 's|defaultPath := "[^"]*"|defaultPath := "${lib.makeBinPath propagatedBuildInputs}"|' cmd/internal/cli/actions.go
 
@@ -64,7 +64,7 @@ buildGoPackage rec {
   '';
 
   meta = with lib; {
-    homepage = "http://www.sylabs.io/";
+    homepage = "https://github.com/apptainer/singularity";
     description = "Application containers for linux";
     license = licenses.bsd3;
     platforms = platforms.linux;
