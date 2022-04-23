From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xconq: fix build by pinning C++ standard version
Date: Sat, 23 Apr 2022 10:04:41 +0000
Message-ID: <169920.patch.c72d40e573b7@nixpkgs.nixlore.dev>
In-Reply-To: <169920@nixpkgs.nixlore.dev>
References: <169920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169920/commits/c72d40e573b799ab764a23093bee928cde08ae2f
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xconq/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/xconq/default.nix b/pkgs/games/xconq/default.nix
index 10a959a676b4..2d28090c595c 100644
--- a/pkgs/games/xconq/default.nix
+++ b/pkgs/games/xconq/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
     "--with-tkconfig=${tk}/lib"
   ];
 
+  CXXFLAGS = " --std=c++11 ";
+
   hardeningDisable = [ "format" ];
 
   patchPhase = ''
