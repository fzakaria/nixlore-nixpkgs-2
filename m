From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lemonbar: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:54:41 +0000
Message-ID: <601574.patch.8b3c572ab09b@nixpkgs.nixlore.dev>
In-Reply-To: <601574@nixpkgs.nixlore.dev>
References: <601574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601574/commits/8b3c572ab09b70d5a8888eb893b88e9f92b14cf3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemonbar/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lemonbar/package.nix b/pkgs/by-name/le/lemonbar/package.nix
index 3aa0b1dbdfe4..b2fbf7a37714 100644
--- a/pkgs/by-name/le/lemonbar/package.nix
+++ b/pkgs/by-name/le/lemonbar/package.nix
@@ -17,9 +17,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-OLhgu0kmMZhjv/VST8AXvIH+ysMq72m4TEOypdnatlU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    perl # pod2man
+  ];
+
   buildInputs = [
     libxcb
-    perl
   ];
 
   installFlags = [
