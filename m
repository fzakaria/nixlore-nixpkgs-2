From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] garble: mark as broken on darwin
Date: Mon, 03 Jan 2022 23:54:29 +0000
Message-ID: <153414.patch.7a95bc1b145a@nixpkgs.nixlore.dev>
In-Reply-To: <153414@nixpkgs.nixlore.dev>
References: <153414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153414/commits/7a95bc1b145aa53a342cbdb2c565524e11fa5acc
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/garble.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/go/garble.nix b/pkgs/build-support/go/garble.nix
index da1e3152ba4c..62fd931643d2 100644
--- a/pkgs/build-support/go/garble.nix
+++ b/pkgs/build-support/go/garble.nix
@@ -30,5 +30,6 @@ buildGoModule rec {
     homepage = "https://github.com/burrowers/garble/";
     maintainers = with lib.maintainers; [ davhau ];
     license = lib.licenses.bsd3;
+    broken = stdenv.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/garble.x86_64-darwin
   };
 }
