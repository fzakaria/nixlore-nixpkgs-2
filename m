From: "Colin Atkinson" <colin.william.atkinson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgit: strip debug symbols from cgit.cgi
Date: Thu, 19 Nov 2020 07:03:31 +0000
Message-ID: <104246.patch.3bc05c26024f@nixpkgs.nixlore.dev>
In-Reply-To: <104246@nixpkgs.nixlore.dev>
References: <104246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104246/commits/3bc05c26024f57d28bcae1ca28536869e3d5416d
X-GitHub-Login: colatkinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debug symbols result in an unneeded runtime dependency on GCC, and
properly stripping them shrinks the size of the closure significantly.
---
 .../version-management/git-and-tools/cgit/default.nix           | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/git-and-tools/cgit/default.nix b/pkgs/applications/version-management/git-and-tools/cgit/default.nix
index 8debc642b457..79c118a200c1 100644
--- a/pkgs/applications/version-management/git-and-tools/cgit/default.nix
+++ b/pkgs/applications/version-management/git-and-tools/cgit/default.nix
@@ -69,6 +69,8 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  stripDebugList = [ "cgit" ];
+
   meta = {
     homepage = "https://git.zx2c4.com/cgit/about/";
     repositories.git = "git://git.zx2c4.com/cgit";
