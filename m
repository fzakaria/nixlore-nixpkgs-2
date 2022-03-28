From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] all-packages.nix: python3Packages recurse into pythonXXPackages
Date: Mon, 28 Mar 2022 03:20:16 +0000
Message-ID: <166029.patch.4182a5a3aa0b@nixpkgs.nixlore.dev>
In-Reply-To: <166029@nixpkgs.nixlore.dev>
References: <166029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166029/commits/4182a5a3aa0b07948cd9c6791403e28dbfd977f1
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should help with ofborg not building
commits which have python3Packages instead of
python39Packages
see https://github.com/NixOS/ofborg/issues/577
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8dd1340c77b..db52cfe4bde0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14055,7 +14055,7 @@ with pkgs;
 
   # pythonPackages further below, but assigned here because they need to be in sync
   python2Packages = dontRecurseIntoAttrs python27Packages;
-  python3Packages = dontRecurseIntoAttrs python39Packages;
+  python3Packages = recurseIntoAttrs python39Packages;
 
   pypy = pypy2;
   pypy2 = pypy27;
