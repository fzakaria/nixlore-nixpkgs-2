From: "Arian van Putten" <arian@feeld.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes: 1.22.6 -> 1.23.3
Date: Sat, 12 Feb 2022 11:02:50 +0000
Message-ID: <159507.patch.b5d3e97afbd4@nixpkgs.nixlore.dev>
In-Reply-To: <159507@nixpkgs.nixlore.dev>
References: <159507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159507/commits/b5d3e97afbd44266984940444fa41590ded86690
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that 1.23 will be the last release to support docker-shim; which is what the kubernetes NixOS module
is still currently using.

For the bump to 1.24 we will need to move to a CRI runtime like CRI-O or containerd. Both are
packaged in nixpkgs already.

The CRI-O maintainers are nix users, so I have a slight preference on picking CRI-O in the
hope to improve the stability. But they should be interchangeable given they both communicate
with kubernetes through the CRI GRPC API.
---
 pkgs/applications/networking/cluster/kubernetes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
index 069b57a6b5e3..adad3ae679d7 100644
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/default.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation rec {
   pname = "kubernetes";
-  version = "1.22.6";
+  version = "1.23.3";
 
   src = fetchFromGitHub {
     owner = "kubernetes";
     repo = "kubernetes";
     rev = "v${version}";
-    sha256 = "sha256-NL00GOdkVLVHTlj1RK1+stssioy+0xbtiKn4FZnCuzs=";
+    sha256 = "sha256-Ccf+9mwDv1Fs0+xN8yDkUjh4A3aGox7rBGesyYtkUDs=";
   };
 
   nativeBuildInputs = [ removeReferencesTo makeWrapper which go rsync installShellFiles ];
