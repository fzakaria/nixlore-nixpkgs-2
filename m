From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: Fix cross-compilation to Windows by not forcing gssSupport
Date: Sat, 02 Sep 2023 19:23:25 +0000
Message-ID: <252987.patch.76775985ce73@nixpkgs.nixlore.dev>
In-Reply-To: <252987@nixpkgs.nixlore.dev>
References: <252987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252987/commits/76775985ce737a5934d51144c8d45a62e76ddf25
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g. `nix build .#pkgsCross.mingwW64.curl` would fail. The params for
curl already have `gssSupport = !isStatic && …`, so removing this
doesn’t really have any effect since it’s already `true` when possible
and `false` for static platforms.

(cherry picked from commit d746f25d19551a98a7890045bc5896c91346360e)
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b04133c4df57e..d91354a6156e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6706,7 +6706,6 @@ with pkgs;
     idnSupport = true;
     zstdSupport = true;
   } // lib.optionalAttrs (!stdenv.hostPlatform.isStatic) {
-    gssSupport = true;
     brotliSupport = true;
   });
 
