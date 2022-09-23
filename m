From: "cidkidnix" <cidkidnix@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bash: give bionic file with comment about "fortify"
Date: Fri, 23 Sep 2022 14:51:44 +0000
Message-ID: <192630.patch.db31db7e84a0@nixpkgs.nixlore.dev>
In-Reply-To: <192630@nixpkgs.nixlore.dev>
References: <192630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192630/commits/db31db7e84a0546882e92a4c4d47de286d2a476e
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/5.1.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/shells/bash/5.1.nix b/pkgs/shells/bash/5.1.nix
index 05f7ba850b80..390dab12c947 100644
--- a/pkgs/shells/bash/5.1.nix
+++ b/pkgs/shells/bash/5.1.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
   hardeningDisable = [ "format" ]
   # bionic libc is super weird and has issues with fortify outside of its own libc, check this comment:
   # https://github.com/NixOS/nixpkgs/pull/192630#discussion_r978985593
+  # or you can check libc/include/sys/cdefs.h in bionic source code
   ++ optional (stdenv.hostPlatform.libc == "bionic") "fortify";
 
   outputs = [ "out" "dev" "man" "doc" "info" ];
