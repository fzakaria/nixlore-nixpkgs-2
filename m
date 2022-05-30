From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] gosmore: mark broken on x86_64
Date: Mon, 30 May 2022 20:41:19 +0000
Message-ID: <175520.patch.170ffe84787f@nixpkgs.nixlore.dev>
In-Reply-To: <175520@nixpkgs.nixlore.dev>
References: <175520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175520/commits/170ffe84787faec91e20af10d7bc4cc748a6ab3f
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gosmore/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/gosmore/default.nix b/pkgs/applications/misc/gosmore/default.nix
index bd87e7b4aeb6..1eeec719e7bd 100644
--- a/pkgs/applications/misc/gosmore/default.nix
+++ b/pkgs/applications/misc/gosmore/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
   patchFlags = [ "-p1" "--binary" ]; # patch has dos style eol
 
   meta = with lib; {
+    broken = stdenv.isx86_64;
     description = "Open Street Map viewer";
     homepage = "https://sourceforge.net/projects/gosmore/";
     maintainers = with maintainers; [
