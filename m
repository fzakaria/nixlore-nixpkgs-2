From: "Dylan Green" <67574902+cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] match libc, instead of useAndroidPrebuilt
Date: Fri, 23 Sep 2022 14:51:42 +0000
Message-ID: <192630.patch.2870a5e506c8@nixpkgs.nixlore.dev>
In-Reply-To: <192630@nixpkgs.nixlore.dev>
References: <192630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192630/commits/2870a5e506c82e538e591e96bd1f1f6c8aafd6c1
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: John Ericson <git@JohnEricson.me>
---
 pkgs/shells/bash/5.1.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/bash/5.1.nix b/pkgs/shells/bash/5.1.nix
index c0b7d87e71c8..d6ec8268ea68 100644
--- a/pkgs/shells/bash/5.1.nix
+++ b/pkgs/shells/bash/5.1.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ]
   # https://android.googlesource.com/platform/bionic/+/1342527b5791a53bf441322ab9adf41c8e060a1e%5E2..1342527b5791a53bf441322ab9adf41c8e060a1e/
-  ++ optional (stdenv.hostPlatform.useAndroidPrebuilt or false) "fortify";
+  ++ optional (stdenv.hostPlatform.libc == "bionic") "fortify";
 
   outputs = [ "out" "dev" "man" "doc" "info" ];
 
