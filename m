From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bintools-wrapper: eliminate build references when cross-compiling
Date: Sun, 22 May 2022 04:59:21 +0000
Message-ID: <173952.patch.7d5909f02f82@nixpkgs.nixlore.dev>
In-Reply-To: <173952@nixpkgs.nixlore.dev>
References: <173952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173952/commits/7d5909f02f82e2ae27580ce97fcb006127ce41fc
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper had references to build platform bash and expand-response-params.
---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7f7b74319a97..b279eb6297ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14076,6 +14076,9 @@ with pkgs;
 
     noLibc = (self.libc == null);
 
+    shell = runtimeShell;
+    buildPackages = pkgs;
+
     inherit bintools libc;
     inherit (darwin) postLinkSignHook signingUtils;
   } // extraArgs; in self);
