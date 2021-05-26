From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toppler: fix darwin build
Date: Wed, 26 May 2021 05:43:47 +0000
Message-ID: <124453.patch.2353879e8d34@nixpkgs.nixlore.dev>
In-Reply-To: <124453@nixpkgs.nixlore.dev>
References: <124453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124453/commits/2353879e8d34eba42e3c4d236ae56e7736ac7d72
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/toppler/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/toppler/default.nix b/pkgs/games/toppler/default.nix
index 08baf2ab6fd2..ffe807410bb4 100644
--- a/pkgs/games/toppler/default.nix
+++ b/pkgs/games/toppler/default.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
+  # The conftest hangs on Hydra runners, because they are not logged in.
+  configureFlags = lib.optional stdenv.isDarwin "--disable-sdltest";
+
   meta = with lib; {
     description = "Jump and run game, reimplementation of Tower Toppler/Nebulus";
     homepage = "http://toppler.sourceforge.net/";
