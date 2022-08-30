From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vladimir.cunat@nic.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-sdk-cpp: full versions builds fine on x86_64-linux
Date: Tue, 30 Aug 2022 15:33:12 +0000
Message-ID: <188983.patch.b77a8d11f29c@nixpkgs.nixlore.dev>
In-Reply-To: <188983@nixpkgs.nixlore.dev>
References: <188983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188983/commits/b77a8d11f29c442623acbb5e95b6cd4d08121cd8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though the RAM/core requirements are quite high during linking.
---
 pkgs/development/libraries/aws-sdk-cpp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
index 6c93302d3abf..7ae09460adda 100644
--- a/pkgs/development/libraries/aws-sdk-cpp/default.nix
+++ b/pkgs/development/libraries/aws-sdk-cpp/default.nix
@@ -121,6 +121,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ eelco orivej ];
     # building ec2 runs out of memory: cc1plus: out of memory allocating 33554372 bytes after a total of 74424320 bytes
-    broken = ((builtins.elem "ec2" apis) || (builtins.elem "*" apis));
+    broken = stdenv.buildPlatform.is32bit && ((builtins.elem "ec2" apis) || (builtins.elem "*" apis));
   };
 }
