From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensmalltalk-vm: fix eval
Date: Fri, 16 Jun 2023 13:19:20 +0000
Message-ID: <238093.patch.e8d09fc809a9@nixpkgs.nixlore.dev>
In-Reply-To: <238093@nixpkgs.nixlore.dev>
References: <238093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238093/commits/e8d09fc809a932a1275042a954e2d0a876de8e2b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/opensmalltalk-vm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
index 82481a8e17eb..3ee6953ba4de 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/default.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -180,7 +180,7 @@ let
 
   platform = stdenv.targetPlatform.system;
 in
-  vmsByPlatform.${platform} or throw (
+  vmsByPlatform.${platform} or (throw (
     "Unsupported platform ${platform}: only the following platforms are supported: " +
     builtins.toString (builtins.attrNames vmsByPlatform)
-  )
+  ))
