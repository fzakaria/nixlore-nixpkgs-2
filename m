From: "Lars Jellema" <lars.jellema@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clean: Accept hardcoded /tmp
Date: Wed, 09 Sep 2020 09:15:29 +0000
Message-ID: <97519.patch.86df18638475@nixpkgs.nixlore.dev>
In-Reply-To: <97519@nixpkgs.nixlore.dev>
References: <97519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97519/commits/86df1863847572ccc93ec5fa1d52cad65cf61167
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/clean/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/clean/default.nix b/pkgs/development/compilers/clean/default.nix
index 0dfd05030b98..9b3f72368e04 100644
--- a/pkgs/development/compilers/clean/default.nix
+++ b/pkgs/development/compilers/clean/default.nix
@@ -28,6 +28,9 @@ stdenv.mkDerivation {
     substituteInPlace src/tools/clm/clm.c --replace '/usr/bin/gcc' $(type -p gcc)
     substituteInPlace src/tools/clm/clm.c --replace '/usr/bin/as' $(type -p as)
 
+    # /tmp is hardcoded in some Clean C files.
+    export TMP=/tmp
+
     cd src
   '';
 
