From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs-18_x: apply aarch64 cross building patch
Date: Tue, 07 Mar 2023 16:57:39 +0000
Message-ID: <220013.patch.be2bcabd58af@nixpkgs.nixlore.dev>
In-Reply-To: <220013@nixpkgs.nixlore.dev>
References: <220013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220013/commits/be2bcabd58afb4eb16a1fb5251fda231a191ef58
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version 18 also contains this patch and thus breaks aarch64 cross
compilation.
---
 pkgs/development/web/nodejs/v18.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index 766fabc3c9e1..a988d6a7fb15 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -12,6 +12,7 @@ buildNodejs {
   version = "18.14.2";
   sha256 = "sha256-+8Nk3SX+4srMDyAz2y2GEV/AdXUxDqDmRAi4Fw0JxoU=";
   patches = [
+    ./revert-arm64-pointer-auth.patch
     ./disable-darwin-v8-system-instrumentation.patch
     ./bypass-darwin-xcrun-node16.patch
   ];
