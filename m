From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: fix build
Date: Sat, 02 Apr 2022 20:23:38 +0000
Message-ID: <166968.patch.ec597f4c8843@nixpkgs.nixlore.dev>
In-Reply-To: <166968@nixpkgs.nixlore.dev>
References: <166968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166968/commits/ec597f4c8843a5560af4c62aa6a0671f62a78603
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
index 25053e837949..4bccb561031a 100644
--- a/pkgs/servers/monitoring/prometheus/default.nix
+++ b/pkgs/servers/monitoring/prometheus/default.nix
@@ -95,8 +95,6 @@ buildGoModule rec {
 
   vendorSha256 = "0qyv8vybx5wg8k8hwvrpp4hz9wv6g4kf9sq5v5qc2bxx6apc0s9r";
 
-  excludedPackages = [ "documentation/prometheus-mixin" ];
-
   nativeBuildInputs = [ nodejs-14_x ];
 
   postPatch = ''
