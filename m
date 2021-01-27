From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nb: Drop run-time dependencies from buildInputs
Date: Wed, 27 Jan 2021 21:35:51 +0000
Message-ID: <110962.patch.92fe28e95ac6@nixpkgs.nixlore.dev>
In-Reply-To: <110962@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962/commits/92fe28e95ac65943177923b5fb21807b891f0732
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nb/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/nb/default.nix b/pkgs/tools/misc/nb/default.nix
index 08bdc3564000..4b1e6a63da2c 100644
--- a/pkgs/tools/misc/nb/default.nix
+++ b/pkgs/tools/misc/nb/default.nix
@@ -1,6 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, installShellFiles
-, bash, git
-}:
+{ stdenv, lib, fetchFromGitHub, installShellFiles }:
 stdenv.mkDerivation rec {
   version = "6.10.1";
   pname = "nb";
@@ -12,7 +10,6 @@ stdenv.mkDerivation rec {
     sha256 = "00c0k12yc2vqx0am1mhcjbn7fh3dab2zixslyh1smzcww275rk59";
   };
 
-  buildInputs = [ bash git ];
   nativeBuildInputs = [ installShellFiles ];
 
   dontBuild = true;
