From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] randtype: mark as broken on darwin
Date: Sun, 27 Feb 2022 01:38:05 +0000
Message-ID: <162037.patch.23380df7de6a@nixpkgs.nixlore.dev>
In-Reply-To: <162037@nixpkgs.nixlore.dev>
References: <162037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162037/commits/23380df7de6a417630aa181e7e5bb60fa475d45d
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/randtype/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/randtype/default.nix b/pkgs/games/randtype/default.nix
index 0eaf2c092160..97993a5ffdac 100644
--- a/pkgs/games/randtype/default.nix
+++ b/pkgs/games/randtype/default.nix
@@ -27,5 +27,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ dandellion ];
     license = licenses.gpl2Only;
     platforms = platforms.unix;
+    broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/randtype.x86_64-darwin
   };
 }
