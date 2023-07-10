From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] util-linux: fix linking login and swap tools to bin output
Date: Mon, 10 Jul 2023 13:54:53 +0000
Message-ID: <242647.patch.4eca45085db2@nixpkgs.nixlore.dev>
In-Reply-To: <242647@nixpkgs.nixlore.dev>
References: <242647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242647/commits/4eca45085db234cd48fcbf4bf5b4932eb74868b6
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/util-linux/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
index 2d70294c01d6..bd87c07879c3 100644
--- a/pkgs/os-specific/linux/util-linux/default.nix
+++ b/pkgs/os-specific/linux/util-linux/default.nix
@@ -117,10 +117,12 @@ stdenv.mkDerivation rec {
 
     moveToOutput sbin/nologin "$login"
     moveToOutput sbin/sulogin "$login"
+    prefix=$login _moveSbin
     ln -svf "$login/bin/"* $bin/bin/
 
     moveToOutput sbin/swapon "$swap"
     moveToOutput sbin/swapoff "$swap"
+    prefix=$swap _moveSbin
     ln -svf "$swap/bin/"* $bin/bin/
 
     installShellCompletion --bash bash-completion/*
