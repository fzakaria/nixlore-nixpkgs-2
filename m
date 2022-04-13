From: =?utf-8?q?Stephan_He=C3=9Felmann?= <shesselm@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] use `-s -w` ldflags
Date: Wed, 13 Apr 2022 17:46:26 +0000
Message-ID: <168512.patch.8db67725fa77@nixpkgs.nixlore.dev>
In-Reply-To: <168512@nixpkgs.nixlore.dev>
References: <168512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168512/commits/8db67725fa77d25eb465397c1be425314bbee434
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/roxctl/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/roxctl/default.nix b/pkgs/applications/networking/cluster/roxctl/default.nix
index d59bbd90ea42..640ff2c8f106 100644
--- a/pkgs/applications/networking/cluster/roxctl/default.nix
+++ b/pkgs/applications/networking/cluster/roxctl/default.nix
@@ -17,7 +17,11 @@ buildGoModule rec {
 
   subPackages = [ "roxctl" ];
 
-  ldflags = [ "-X github.com/stackrox/rox/pkg/version/internal.MainVersion=${version}" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/stackrox/rox/pkg/version/internal.MainVersion=${version}"
+  ];
 
   postInstall = ''
     installShellCompletion --cmd roxctl \
