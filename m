From: "Filippo Berto" <berto.f@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Switch to pkg-config
Date: Sun, 31 Oct 2021 17:19:40 +0000
Message-ID: <144012.patch.35a43522f2cc@nixpkgs.nixlore.dev>
In-Reply-To: <144012@nixpkgs.nixlore.dev>
References: <144012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144012/commits/35a43522f2cc8bfbce992c1734ba35d02b64f1b9
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgconfig` is a compatibility alias to `pkg-config`
---
 pkgs/tools/networking/ndn-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/ndn-tools/default.nix b/pkgs/tools/networking/ndn-tools/default.nix
index 72cf46a8b161..93b5ac2a9b8b 100644
--- a/pkgs/tools/networking/ndn-tools/default.nix
+++ b/pkgs/tools/networking/ndn-tools/default.nix
@@ -5,7 +5,7 @@
 , doxygen
 , boost
 , sqlite
-, pkgconfig
+, pkg-config
 , python3
 , python3Packages
 , wafHook
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     sha256 = "1q2d0v8srqjbvigr570qw6ia0d9f88aj26ccyxkzjjwwqdx3y4fy";
   };
 
-  nativeBuildInputs = [ pkgconfig wafHook doxygen python3 python3Packages.sphinx ];
+  nativeBuildInputs = [ pkg-config wafHook doxygen python3 python3Packages.sphinx ];
   buildInputs = [ ndn-cxx boost libpcap openssl ];
 
   wafConfigureFlags = [
