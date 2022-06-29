From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] colima: use updated Makefile in build and install phases
Date: Wed, 29 Jun 2022 06:23:05 +0000
Message-ID: <179522.patch.491d84f08d5b@nixpkgs.nixlore.dev>
In-Reply-To: <179522@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522/commits/491d84f08d5b20c764c15c925716e954e1d095ab
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/colima/default.nix         | 45 ++++++++++++-------
 1 file changed, 29 insertions(+), 16 deletions(-)

diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
index 4b756bb720a0..26df87bd5f11 100644
--- a/pkgs/applications/virtualization/colima/default.nix
+++ b/pkgs/applications/virtualization/colima/default.nix
@@ -4,6 +4,11 @@
 , installShellFiles
 , lima
 , makeWrapper
+, git
+, perl
+, qemu
+, gvproxy
+, openssl
 }:
 
 buildGo118Module rec {
@@ -11,33 +16,41 @@ buildGo118Module rec {
   version = "0.4.2";
 
   src = fetchFromGitHub {
-    owner = "abiosoft";
+    owner = "tricktron";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-66nKH5jxTzLB9bg2lH1E8Cc0GZ6C/N/+yPYhCVEKOBY=";
-
+    rev = "28099f15bb701ada2a0eecfc195b5b1638a50491";
+    sha256 = "BOb0aqSdW7LWCaJA/PVAjNtvqCRbLwdOgWOM1G5jX6k=";
     # We need the git revision
     leaveDotGit = true;
-    postFetch = ''
-      git -C $out rev-parse HEAD > $out/.git-revision
-      rm -rf $out/.git
-    '';
   };
 
-  nativeBuildInputs = [ installShellFiles makeWrapper ];
+  nativeBuildInputs = [ installShellFiles makeWrapper git openssl ];
+
+  vendorSha256 = "jDzDwK7qA9lKP8CfkKzfooPDrHuHI4OpiLXmX9vOpOg=";
 
-  vendorSha256 = "sha256-91Ex3RPWxOHyZcR3Bo+bRdDAFw2mEGiC/uNKjdX2kuw=";
+  CGO_ENABLED = 0;
 
-  doCheck = false;
+  buildPhase = ''
+    runHook preBuild
+    make build VERSION=0.4.2 REVISION=$(git rev-parse --short HEAD)
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    make test
+    runHook postCheck
+  '';
 
-  preConfigure = ''
-    ldflags="-X github.com/abiosoft/colima/config.appVersion=${version}
-              -X github.com/abiosoft/colima/config.revision=$(cat .git-revision)"
+  installPhase = ''
+    runHook preInstall
+    make install INSTALL_DIR=$out/bin
+    runHook postInstall
   '';
 
   postInstall = ''
     wrapProgram $out/bin/colima \
-      --prefix PATH : ${lib.makeBinPath [ lima ]}
+      --prefix PATH : ${lib.makeBinPath [ lima qemu gvproxy ]}
 
     installShellCompletion --cmd colima \
       --bash <($out/bin/colima completion bash) \
@@ -49,6 +62,6 @@ buildGo118Module rec {
     description = "Container runtimes on MacOS with minimal setup";
     homepage = "https://github.com/abiosoft/colima";
     license = licenses.mit;
-    maintainers = with maintainers; [ aaschmid ];
+    maintainers = with maintainers; [ aaschmid tricktron ];
   };
 }
