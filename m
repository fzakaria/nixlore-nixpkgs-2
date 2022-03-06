From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdragon: 1.1.1 -> 1.2.0
Date: Sun, 06 Mar 2022 20:34:19 +0000
Message-ID: <163058.patch.a4e4e497dfe8@nixpkgs.nixlore.dev>
In-Reply-To: <163058@nixpkgs.nixlore.dev>
References: <163058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163058/commits/a4e4e497dfe8e1f140569d34e1d14b3b96ab2924
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xdragon/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/X11/xdragon/default.nix b/pkgs/tools/X11/xdragon/default.nix
index 39f291a88493..7061a8f0a1cf 100644
--- a/pkgs/tools/X11/xdragon/default.nix
+++ b/pkgs/tools/X11/xdragon/default.nix
@@ -2,19 +2,19 @@
 
 stdenv.mkDerivation rec {
   pname = "xdragon";
-  version = "1.1.1";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "mwh";
     repo = "dragon";
     rev = "v${version}";
-    sha256 = "0fgzz39007fdjwq72scp0qygp2v3zc5f1xkm0sxaa8zxm25g1bra";
+    sha256 = "sha256-wqG6idlVvdN+sPwYgWu3UL0la5ssvymZibiak3KeV7M=";
   };
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ gtk3 ];
 
-  installFlags = [ "PREFIX=${placeholder "out"}/bin" ];
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
   postInstall = ''
     ln -s $out/bin/dragon $out/bin/xdragon
   '';
