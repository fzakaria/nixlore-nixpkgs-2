From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] flutter: Only enable Linux desktop support by default on Linux
Date: Sun, 13 Nov 2022 20:34:46 +0000
Message-ID: <201075.patch.e2adc5d8997a@nixpkgs.nixlore.dev>
In-Reply-To: <201075@nixpkgs.nixlore.dev>
References: <201075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201075/commits/e2adc5d8997a8a63cd3e69d9ac21b94a34c7f536
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/wrapper.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index 05a64f170287..e20bc0497512 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -1,6 +1,7 @@
 { lib
+, stdenv
 , flutter
-, supportsLinuxDesktop ? true
+, supportsLinuxDesktop ? stdenv.isLinux
 , makeWrapper
 , runCommandLocal
 , writeShellScript
