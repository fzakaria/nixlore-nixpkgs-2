From: "Narek Asadorian" <narek.asadorian@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/networking/slackcat/default.nix
Date: Tue, 25 Aug 2020 01:46:46 +0000
Message-ID: <96222.patch.661129cb45da@nixpkgs.nixlore.dev>
In-Reply-To: <96222@nixpkgs.nixlore.dev>
References: <96222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96222/commits/661129cb45da37b1411cf42a02eafda2aab1a583
X-GitHub-Login: nasadorian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/networking/slackcat/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/slackcat/default.nix b/pkgs/tools/networking/slackcat/default.nix
index 69d911a1366b..77453decde64 100644
--- a/pkgs/tools/networking/slackcat/default.nix
+++ b/pkgs/tools/networking/slackcat/default.nix
@@ -3,14 +3,16 @@
 buildGoPackage rec {
   pname = "slackcat";
   version = "1.6";
-  goPackagePath = "github.com/bcicen/slackcat";
+
   src = fetchFromGitHub {
     owner = "bcicen";
     repo = "${pname}";
     rev = "v${version}";
     sha256 = "1ha9b2dffpxqs159ldqdh1aibn3316xab19vdn2yjgk8r508wm31";
   };
-  goDeps = ./deps.nix;
+
+  goPackagePath = "github.com/bcicen/slackcat";
+
   meta = with stdenv.lib; {
     description = "CLI utility to post files and command output to slack";
     homepage = "http://slackcat.chat/";
