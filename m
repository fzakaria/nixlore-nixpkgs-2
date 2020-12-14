From: =?utf-8?q?L=C3=A9o_Gaspard?= <github@leo.gaspard.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add comments to explain why we need both version and rev
Date: Mon, 14 Dec 2020 21:31:56 +0000
Message-ID: <106928.patch.c780c24c4cf0@nixpkgs.nixlore.dev>
In-Reply-To: <106928@nixpkgs.nixlore.dev>
References: <106928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106928/commits/c780c24c4cf0c35d546ee1209aa96dbb084bdf3f
X-GitHub-Login: wilsonehusin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/sonobuoy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/sonobuoy/default.nix b/pkgs/applications/networking/cluster/sonobuoy/default.nix
index 34b440d860cc..f33de20e693c 100644
--- a/pkgs/applications/networking/cluster/sonobuoy/default.nix
+++ b/pkgs/applications/networking/cluster/sonobuoy/default.nix
@@ -1,11 +1,11 @@
 { lib, buildGoModule, fetchFromGitHub }:
 
-# SHA of ${version} for the tool's help output
+# SHA of ${version} for the tool's help output. Unfortunately this is needed in build flags.
 let rev = "f6e19140201d6bf2f1274bf6567087bc25154210";
 in
 buildGoModule rec {
   pname = "sonobuoy";
-  version = "0.20.0";
+  version = "0.20.0"; # Do not forget to update `rev` above
 
   goPackagePath = "github.com/vmware-tanzu/sonobuoy";
 
