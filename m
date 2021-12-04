From: "Thomas Wu" <ixnij.wu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] atuin: add aarch64-darwin to badplatforms
Date: Sat, 04 Dec 2021 02:36:49 +0000
Message-ID: <148544.patch.7435af833d99@nixpkgs.nixlore.dev>
In-Reply-To: <148544@nixpkgs.nixlore.dev>
References: <148544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148544/commits/7435af833d991055d13cf515babb26de7fa4cfc7
X-GitHub-Login: ixnij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot successfully build this package on the aarch64-darwin platform, and the upstream does not seem to support aarch64-darwin.
---
 pkgs/tools/misc/atuin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
index 3157fc51b58a..de750db274ba 100644
--- a/pkgs/tools/misc/atuin/default.nix
+++ b/pkgs/tools/misc/atuin/default.nix
@@ -27,5 +27,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/ellie/atuin";
     license = licenses.mit;
     maintainers = [ maintainers.onsails ];
+    badPlatforms = [ "aarch64-darwin" ];
   };
 }
