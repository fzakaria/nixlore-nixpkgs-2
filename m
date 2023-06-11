From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gosh: use release
Date: Sun, 11 Jun 2023 11:56:25 +0000
Message-ID: <237185.patch.4e652ceabaa4@nixpkgs.nixlore.dev>
In-Reply-To: <237185@nixpkgs.nixlore.dev>
References: <237185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237185/commits/4e652ceabaa4ec2d1ff6068ba175137305fd889d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gosh/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/security/gosh/default.nix b/pkgs/tools/security/gosh/default.nix
index a4c74f1a5636..41ef9fa1f540 100644
--- a/pkgs/tools/security/gosh/default.nix
+++ b/pkgs/tools/security/gosh/default.nix
@@ -5,18 +5,16 @@
 
 buildGoModule rec {
   pname = "gosh";
-  # https://github.com/redcode-labs/GoSH/issues/4
-  version = "2020523-${lib.strings.substring 0 7 rev}";
-  rev = "7ccb068279cded1121eacc5a962c14b2064a1859";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "redcode-labs";
     repo = "GoSH";
-    inherit rev;
-    sha256 = "143ig0lqnkpnydhl8gnfzhg613x4wc38ibdbikkqwfyijlr6sgzd";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-h4WqaN2okAeaU/+0fs8zLYDtyQLuLkCDdGrkGz8rdhg=";
   };
 
-  vendorSha256 = "sha256-ITz6nkhttG6bsIZLsp03rcbEBHUQ7pFl4H6FOHTXIU4=";
+  vendorHash = "sha256-ITz6nkhttG6bsIZLsp03rcbEBHUQ7pFl4H6FOHTXIU4=";
 
   subPackages = [ "." ];
 
