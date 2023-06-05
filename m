From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] libimobiledevice-glue: 0.pre+date=2022-05-22 -> 1.0.0
Date: Mon, 05 Jun 2023 07:03:31 +0000
Message-ID: <236033.patch.a0e56619405b@nixpkgs.nixlore.dev>
In-Reply-To: <236033@nixpkgs.nixlore.dev>
References: <236033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236033/commits/a0e56619405b585cacdc4315126a5beebf59db4c
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libimobiledevice-glue/default.nix      | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libimobiledevice-glue/default.nix b/pkgs/development/libraries/libimobiledevice-glue/default.nix
index 21daddb7ba3d..5c602a4ee9aa 100644
--- a/pkgs/development/libraries/libimobiledevice-glue/default.nix
+++ b/pkgs/development/libraries/libimobiledevice-glue/default.nix
@@ -8,15 +8,15 @@
 
 stdenv.mkDerivation rec {
   pname = "libimobiledevice-glue";
-  version = "0.pre+date=2022-05-22";
+  version = "1.0.0";
 
   outputs = [ "out" "dev" ];
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = pname;
-    rev = "d2ff7969dcd0a12e4f18f63dab03e6cd03054fcb";
-    hash = "sha256-BAdpJK6/iUKCNYLaCJQo0VK63AdIafO8wGbNhnvEc/o=";
+    rev = version;
+    hash = "sha256-9TjIYz6w61JaJgOJtWteIDk9bO3NnXp/2ZJwdirFcYM=";
   };
 
   nativeBuildInputs = [
@@ -28,9 +28,13 @@ stdenv.mkDerivation rec {
     libplist
   ];
 
+  preAutoreconf = ''
+    export RELEASE_VERSION=${version}
+  '';
+
   meta = with lib; {
     homepage = "https://github.com/libimobiledevice/libimobiledevice-glue";
-    description = "Library with common code used by the libraries and tools around the libimobiledevice project.";
+    description = "Library with common code used by the libraries and tools around the libimobiledevice project";
     license = licenses.lgpl21Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ infinisil ];
