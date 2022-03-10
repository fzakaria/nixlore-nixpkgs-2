From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Thu, 10 Mar 2022 22:15:39 +0000
Message-ID: <163625.patch.ea80be6ad247@nixpkgs.nixlore.dev>
In-Reply-To: <163625@nixpkgs.nixlore.dev>
References: <163625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163625/commits/ea80be6ad24731a8021b8c8a0fc2e74a1baa3146
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/flintlock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/flintlock/default.nix b/pkgs/applications/virtualization/flintlock/default.nix
index 9324f0a4ee98..d258604496eb 100644
--- a/pkgs/applications/virtualization/flintlock/default.nix
+++ b/pkgs/applications/virtualization/flintlock/default.nix
@@ -21,7 +21,7 @@ buildGoModule rec{
 
   vendorSha256 = "sha256-EjVlM6AD+O/z6+R5TRBmmRWbrP4C+qyvsnEjwOkDkUE=";
 
-  subPackages = ["cmd/flintlock-metrics" "cmd/flintlockd"];
+  subPackages = [ "cmd/flintlock-metrics" "cmd/flintlockd" ];
 
   ldflags = [ "-s" "-w" "-X github.com/weaveworks/flintlock/internal/version.Version=v${version}" ];
 
@@ -35,7 +35,7 @@ buildGoModule rec{
 
   postInstall = ''
     for prog in flintlockd flintlock-metrics; do
-        wrapProgram "$out/bin/$prog" --prefix PATH : ${lib.makeBinPath [ cni-plugins firecracker containerd runc ]}
+      wrapProgram "$out/bin/$prog" --prefix PATH : ${lib.makeBinPath [ cni-plugins firecracker containerd runc ]}
     done
   '';
 
