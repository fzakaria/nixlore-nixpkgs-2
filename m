From: "Viktor Kronvall" <viktor.kronvall@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudnn: Propagate only the `cudatoolkit.lib` output
Date: Wed, 13 Oct 2021 13:41:42 +0000
Message-ID: <141504.patch.48c62539a84e@nixpkgs.nixlore.dev>
In-Reply-To: <141504@nixpkgs.nixlore.dev>
References: <141504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141504/commits/48c62539a84e97b30aceb0c72762f76a58ceb92b
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/cudnn/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
index f5a4fac1a908..fbbf52aaacb0 100644
--- a/pkgs/development/libraries/science/math/cudnn/generic.nix
+++ b/pkgs/development/libraries/science/math/cudnn/generic.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation {
   '';
 
   propagatedBuildInputs = [
-    cudatoolkit
+    (lib.getLib cudatoolkit)
   ];
 
   passthru = {
