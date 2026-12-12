From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lemonbar-xft: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:54:42 +0000
Message-ID: <601574.patch.31a00be5e255@nixpkgs.nixlore.dev>
In-Reply-To: <601574@nixpkgs.nixlore.dev>
References: <601574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601574/commits/31a00be5e25510e2b8e094ebba5fec770d697176
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemonbar-xft/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lemonbar-xft/package.nix b/pkgs/by-name/le/lemonbar-xft/package.nix
index 9cf754b87b3f..f71db8fdce58 100644
--- a/pkgs/by-name/le/lemonbar-xft/package.nix
+++ b/pkgs/by-name/le/lemonbar-xft/package.nix
@@ -18,10 +18,16 @@ stdenv.mkDerivation {
     sha256 = "sha256-BNYBbUouqqsRQaPkpg+UKg62IV9uI34gKJuiAM94CBU=";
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
     libxft
-    perl
   ];
 
   installFlags = [
