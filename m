From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yapesdl: fix darwin build
Date: Tue, 18 May 2021 16:39:55 +0000
Message-ID: <123540.patch.47a1b5e57fe0@nixpkgs.nixlore.dev>
In-Reply-To: <123540@nixpkgs.nixlore.dev>
References: <123540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123540/commits/47a1b5e57fe045cecda740ceca7aa69d16b09341
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/yapesdl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/emulators/yapesdl/default.nix b/pkgs/misc/emulators/yapesdl/default.nix
index 307068cde045..5f4b7771fb5f 100644
--- a/pkgs/misc/emulators/yapesdl/default.nix
+++ b/pkgs/misc/emulators/yapesdl/default.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
     SDL2
   ];
 
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}c++" ];
+
   installPhase = ''
     runHook preInstall
     install --directory $out/bin $out/share/doc/$pname
