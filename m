From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hclfmt: fix build on darwin
Date: Mon, 25 Jul 2022 22:42:55 +0000
Message-ID: <182884.patch.9933d75a7869@nixpkgs.nixlore.dev>
In-Reply-To: <182884@nixpkgs.nixlore.dev>
References: <182884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182884/commits/9933d75a78693176e048b3f63d6e3d3e6362595f
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45f27c13f7f6..468cdde7d73c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16082,7 +16082,10 @@ with pkgs;
 
   hcloud = callPackage ../development/tools/hcloud { };
 
-  hclfmt = callPackage ../development/tools/hclfmt { };
+  hclfmt = callPackage ../development/tools/hclfmt {
+    # pinned due to build failure or vendoring problems. When unpinning double check with: nix-build -A $name.go-modules --rebuild
+    buildGoModule = buildGo117Module;
+  };
 
   help2man = callPackage ../development/tools/misc/help2man { };
 
