From: "Thibault Gagnaux" <tgagnaux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lima-bin: use autoPatchelfHook to fix build on linux
Date: Thu, 05 Jan 2023 14:11:50 +0000
Message-ID: <209171.patch.4d427f4d2058@nixpkgs.nixlore.dev>
In-Reply-To: <209171@nixpkgs.nixlore.dev>
References: <209171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209171/commits/4d427f4d2058bbee41263097ba69158e4b772983
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/lima/bin.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/lima/bin.nix b/pkgs/applications/virtualization/lima/bin.nix
index b69fb6556f6b..3372a072f136 100644
--- a/pkgs/applications/virtualization/lima/bin.nix
+++ b/pkgs/applications/virtualization/lima/bin.nix
@@ -5,6 +5,7 @@
 , installShellFiles
 , qemu
 , makeBinaryWrapper
+, autoPatchelfHook
 }:
 
 let
@@ -46,12 +47,14 @@ stdenvNoCC.mkDerivation {
 
   sourceRoot = ".";
 
-  nativeBuildInputs = [ makeBinaryWrapper installShellFiles ];
+  nativeBuildInputs = [ makeBinaryWrapper installShellFiles ]
+    ++ lib.optionals stdenvNoCC.isLinux [ autoPatchelfHook ];
 
   installPhase = ''
     runHook preInstall
     mkdir -p $out
     cp -r bin share $out
+    chmod +x $out/bin/limactl
     wrapProgram $out/bin/limactl \
       --prefix PATH : ${lib.makeBinPath [ qemu ]}
     installShellCompletion --cmd limactl \
