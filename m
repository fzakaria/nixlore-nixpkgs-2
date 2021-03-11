From: "Andrei Pampu" <pampu.s.andrei@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] jackett: 0.17.671 -> 0.17.677
Date: Thu, 11 Mar 2021 15:09:33 +0000
Message-ID: <115945.patch.3e41ea473218@nixpkgs.nixlore.dev>
In-Reply-To: <115945@nixpkgs.nixlore.dev>
References: <115945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115945/commits/3e41ea4732185030e4f6852b47dc3319fa44e403
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index 286a5ffe01f3..5d7fb7027e46 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -1,12 +1,24 @@
 { lib, stdenv, fetchurl, dotnetCorePackages, makeWrapper, curl, icu60, openssl, zlib, nixosTests }:
 
-stdenv.mkDerivation rec {
+let
+  suffix = {
+    x86_64-linux = "LinuxAMDx64";
+    aarch64-linux = "LinuxARM64";
+    x86_64-darwin = "macOS";
+  }."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  hash = {
+    x86_64-linux = "1mpm8kji4npc44cs51r75xxdq74gxxdnfffazlbgypcabcb46gzp";
+    aarch64-linux = "18slsjzqs52frmbq6a0c3zrpa5fgf9sfxmzbkrffllc8m54rhcjn";
+    x86_64-darwin = "161df7s2skg8wbd7kpbs9qhyka0ywqcbc44zpz4c16mvax0a6wls";
+  }."${stdenv.hostPlatform.system}";
+
+in stdenv.mkDerivation rec {
   pname = "jackett";
-  version = "0.17.671";
+  version = "0.17.677";
 
   src = fetchurl {
-    url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.LinuxAMDx64.tar.gz";
-    sha256 = "19yhfyznkqdwj408hz5481lvaz7ri6sib7bsmh0lxg0mvx35rq9r";
+    url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.${suffix}.tar.gz";
+    sha256 = hash;
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -29,6 +41,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Jackett/Jackett/";
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ edwtjo nyanloutre purcell ];
-    platforms = platforms.all;
+    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" ];
   };
 }
