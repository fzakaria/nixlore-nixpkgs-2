From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lima: add wrapper and lima-unwrapped
Date: Wed, 29 Jun 2022 06:15:27 +0000
Message-ID: <179521.patch.ccf63507158e@nixpkgs.nixlore.dev>
In-Reply-To: <179521@nixpkgs.nixlore.dev>
References: <179521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179521/commits/ccf63507158ea75a46b44adbfffed2835d9224a8
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/lima/default.nix           |  3 --
 .../virtualization/lima/wrapper.nix           | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 40 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/applications/virtualization/lima/wrapper.nix

diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
index c6b9b4149fea..3640ea195a11 100644
--- a/pkgs/applications/virtualization/lima/default.nix
+++ b/pkgs/applications/virtualization/lima/default.nix
@@ -2,7 +2,6 @@
 , buildGoModule
 , fetchFromGitHub
 , installShellFiles
-, qemu
 , makeWrapper
 }:
 
@@ -36,8 +35,6 @@ buildGoModule rec {
     runHook preInstall
     mkdir -p $out
     cp -r _output/* $out
-    wrapProgram $out/bin/limactl \
-      --prefix PATH : ${lib.makeBinPath [ qemu ]}
     installShellCompletion --cmd limactl \
       --bash <($out/bin/limactl completion bash) \
       --fish <($out/bin/limactl completion fish) \
diff --git a/pkgs/applications/virtualization/lima/wrapper.nix b/pkgs/applications/virtualization/lima/wrapper.nix
new file mode 100644
index 000000000000..16608157fa1e
--- /dev/null
+++ b/pkgs/applications/virtualization/lima/wrapper.nix
@@ -0,0 +1,37 @@
+{ lib
+, runCommand
+, makeWrapper
+, lima-unwrapped
+, qemu
+, extraPackages ? [ ]
+}:
+
+let
+  lima = lima-unwrapped;
+
+  binPath = lib.makeBinPath (
+    [
+      qemu
+    ]
+    ++ extraPackages
+  );
+
+in
+runCommand lima.name
+{
+  name = "${lima.pname}-wrapper-${lima.version}";
+
+  inherit (lima) pname version passthru;
+
+  preferLocalBuild = true;
+
+  meta = builtins.removeAttrs lima.meta [ "outputsToInstall" ];
+
+  nativeBuildInputs = [ makeWrapper ];
+}
+  ''
+    mkdir -p $out/bin
+    ln -s ${lima-unwrapped}/share $out/share
+    makeWrapper ${lima-unwrapped}/bin/limactl $out/bin/limactl \
+      --prefix PATH : ${binPath}
+  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 59fa09232af8..1e85fea156aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34441,7 +34441,9 @@ with pkgs;
 
   colima = callPackage ../applications/virtualization/colima { };
 
-  lima = callPackage ../applications/virtualization/lima { };
+  lima = callPackage ../applications/virtualization/lima/wrapper.nix { };
+
+  lima-unwrapped = callPackage ../applications/virtualization/lima { };
 
   logtop = callPackage ../tools/misc/logtop { };
 
