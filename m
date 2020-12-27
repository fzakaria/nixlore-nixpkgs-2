From: "fomichevmi" <59839128+fomichevmi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tremor: fix src link
Date: Sun, 27 Dec 2020 00:21:58 +0000
Message-ID: <107678.patch.db7f8c2227b0@nixpkgs.nixlore.dev>
In-Reply-To: <107678@nixpkgs.nixlore.dev>
References: <107678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107678/commits/db7f8c2227b0a9095caa8be8450ef556160d27c6
X-GitHub-Login: nickfraser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tremor/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/tremor/default.nix b/pkgs/development/libraries/tremor/default.nix
index 91b6d2cb1674..bd2bbc420cd6 100644
--- a/pkgs/development/libraries/tremor/default.nix
+++ b/pkgs/development/libraries/tremor/default.nix
@@ -1,10 +1,12 @@
-{ stdenv, fetchgit, autoreconfHook, pkgconfig, libogg }:
+{ stdenv, fetchFromGitLab, autoreconfHook, pkgconfig, libogg }:
 
 stdenv.mkDerivation {
   name = "tremor-unstable-2018-03-16";
 
-  src = fetchgit {
-    url = https://git.xiph.org/tremor.git;
+  src = fetchFromGitLab {
+    owner = "xiph";
+    repo = "tremor";
+    domain = "gitlab.xiph.org";
     rev = "562307a4a7082e24553f3d2c55dab397a17c4b4f";
     sha256 = "0m07gq4zfgigsiz8b518xyb19v7qqp76qmp7lb262825vkqzl3zq";
   };
