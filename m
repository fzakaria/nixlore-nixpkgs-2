From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rr-zen_workaround: set meta.broken
Date: Tue, 26 Oct 2021 11:33:16 +0000
Message-ID: <142947.patch.cd1b1ad03b51@nixpkgs.nixlore.dev>
In-Reply-To: <142947@nixpkgs.nixlore.dev>
References: <142947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142947/commits/cd1b1ad03b51cebf3ee36c28818642b8cc55bceb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... on kernels that are too old for the code to build.
I could have thought of this straight away.
---
 pkgs/development/tools/analysis/rr/zen_workaround.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/analysis/rr/zen_workaround.nix b/pkgs/development/tools/analysis/rr/zen_workaround.nix
index d15587d2a811..a79c70821558 100644
--- a/pkgs/development/tools/analysis/rr/zen_workaround.nix
+++ b/pkgs/development/tools/analysis/rr/zen_workaround.nix
@@ -40,5 +40,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2;
     maintainers = [ maintainers.vcunat ];
     platforms = platforms.linux;
+    broken = versionOlder kernel.version "4.19"; # 4.14 breaks and 4.19 works
   };
 }
