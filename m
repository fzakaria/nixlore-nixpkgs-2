From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixStatic: set derivation pname to "nix-static"
Date: Tue, 13 Apr 2021 09:54:05 +0000
Message-ID: <119310.patch.efbb24134cec@nixpkgs.nixlore.dev>
In-Reply-To: <119310@nixpkgs.nixlore.dev>
References: <119310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119310/commits/efbb24134cec9f76b928587b3ac4b68dc2fd41f0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a workaround for the issue a lot of people have been having
where nix-env -u would think that nixStatic was a newer version of nix
and “upgrade” it to that package, breaking setups in the process.

Reference https://github.com/NixOS/nixpkgs/issues/118481
---
 pkgs/top-level/all-packages.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 020cb17a25a5..03e94d4687b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29752,7 +29752,14 @@ in
     nixUnstable
     nixFlakes;
 
-  nixStatic = pkgsStatic.nix;
+  nixStatic = pkgsStatic.nix.overrideAttrs (attrs: rec {
+    # workaround: make sure that the derivation's name is
+    # not too similar to pkgs.nix, so nix-env -u doesn't
+    # interpret the host suffix of nixStatic as a newer
+    # version than 2.3.10 and “upgrade” nix to nixStatic,
+    # breaking users' setups in the process.
+    pname = "nix-static";
+  });
 
   nixops = callPackage ../tools/package-management/nixops { };
 
