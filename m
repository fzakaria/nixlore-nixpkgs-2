From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hopper: mark aarch64-linux as unsupported
Date: Mon, 18 Jul 2022 11:38:15 +0000
Message-ID: <181941.patch.2d62eb9aabe0@nixpkgs.nixlore.dev>
In-Reply-To: <181941@nixpkgs.nixlore.dev>
References: <181941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181941/commits/2d62eb9aabe0e7e226b3d420248c497206815af2
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/hopper/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
index e296070b8e02..c4214b12f530 100644
--- a/pkgs/development/tools/analysis/hopper/default.nix
+++ b/pkgs/development/tools/analysis/hopper/default.nix
@@ -66,11 +66,14 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://www.hopperapp.com/index.html";
     description = "A macOS and Linux Disassembler";
+    downloadPage = "https://www.hopperapp.com/download.html";
+    changelog = "https://www.hopperapp.com/rss/html_changelog.php";
     license = licenses.unfree;
+    mainProgram = "hopper";
     maintainers = with maintainers; [
       luis
       Enteee
     ];
-    platforms = platforms.linux;
+    platforms = [ "x86_64-linux" /* aarch64-linux is not supported */ ];
   };
 }
