From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] uvcdynctrl: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:56:51 +0000
Message-ID: <601507.patch.b8d224257eca@nixpkgs.nixlore.dev>
In-Reply-To: <601507@nixpkgs.nixlore.dev>
References: <601507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601507/commits/b8d224257eca04c5a09b52f660f1ba7faf519ce1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uvcdynctrl/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uv/uvcdynctrl/package.nix b/pkgs/by-name/uv/uvcdynctrl/package.nix
index d242fd1f37a6..26b09e2153ec 100644
--- a/pkgs/by-name/uv/uvcdynctrl/package.nix
+++ b/pkgs/by-name/uv/uvcdynctrl/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   pkg-config,
   libxml2,
@@ -19,12 +20,18 @@ stdenv.mkDerivation {
     sha256 = "0s15xxgdx8lnka7vi8llbf6b0j4rhbjl6yp0qxaihysf890xj73s";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
     udevCheckHook
   ];
-  buildInputs = [ libxml2 ];
+  buildInputs = [
+    bashNonInteractive # Shebang of the udev helper script lib/udev/uvcdynctrl
+    libxml2
+  ];
 
   prePatch = ''
     local fixup_list=(
