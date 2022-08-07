From: "Yestin L. Harrison" <yestin@ylh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bmake: unmark as broken on (aarch64-)darwin
Date: Sun, 07 Aug 2022 02:11:39 +0000
Message-ID: <185498.patch.58490e244ea6@nixpkgs.nixlore.dev>
In-Reply-To: <185498@nixpkgs.nixlore.dev>
References: <185498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185498/commits/58490e244ea66acdee5d22d7b760aac4581106f9
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bmake/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bmake/default.nix b/pkgs/development/tools/build-managers/bmake/default.nix
index d577b62a193a..5afbf979700f 100644
--- a/pkgs/development/tools/build-managers/bmake/default.nix
+++ b/pkgs/development/tools/build-managers/bmake/default.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     maintainers = with maintainers; [ thoughtpolice AndersonTorres ];
     platforms = platforms.unix;
-    broken = stdenv.isAarch64; # ofborg complains
+    broken = with stdenv; isAarch64 && !isDarwin; # ofborg complains
   };
 
   passthru.tests.bmakeMusl = pkgsMusl.bmake;
