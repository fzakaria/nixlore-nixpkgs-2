From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildGoModule: support vendorSha256 = NOCHROOT
Date: Thu, 21 Jul 2022 09:06:36 +0000
Message-ID: <182320.patch.f6499ba08168@nixpkgs.nixlore.dev>
In-Reply-To: <182320@nixpkgs.nixlore.dev>
References: <182320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182320/commits/f6499ba08168a803b9a9798f1e896b740d232155
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 837f72a413db..957809d6a252 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -23,6 +23,8 @@
 #
 # if vendorSha256 is null, then we won't fetch any dependencies and
 # rely on the vendor folder within the source.
+# if vendorSha256 is symbols.NOCHROOT, then we disable the build sandbox while
+# fetching the dependendencies.
 , vendorSha256
 # Whether to delete the vendor folder supplied with the source.
 , deleteVendor ? false
@@ -129,6 +131,9 @@ let
 
     dontFixup = true;
   }; in modArgs // (
+    if vendorSha256 == lib.symbols.NOCHROOT then
+      { __noChroot = true; }
+    else
       {
         outputHashMode = "recursive";
         outputHashAlgo = "sha256";
