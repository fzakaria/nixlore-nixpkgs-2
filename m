From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] corosync: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:59:52 +0000
Message-ID: <601510.patch.066c56401a3d@nixpkgs.nixlore.dev>
In-Reply-To: <601510@nixpkgs.nixlore.dev>
References: <601510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601510/commits/066c56401a3d4bbfc3f8738dc9cbe534dd31f8e3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corosync/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/co/corosync/package.nix b/pkgs/by-name/co/corosync/package.nix
index a83bb61cd856..abd5c6400784 100644
--- a/pkgs/by-name/co/corosync/package.nix
+++ b/pkgs/by-name/co/corosync/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchpatch2,
+  bashNonInteractive,
   makeWrapper,
   pkg-config,
   kronosnet,
@@ -41,12 +42,16 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     pkg-config
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of corosync-blackbox
     kronosnet
     nss
     nspr
