From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haveged: exclude Darwin platforms
Date: Sat, 12 Feb 2022 10:00:17 +0000
Message-ID: <159495.patch.b41296182e73@nixpkgs.nixlore.dev>
In-Reply-To: <159495@nixpkgs.nixlore.dev>
References: <159495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159495/commits/b41296182e7378002cceb5a1ab4b07869baec450
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/haveged/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/haveged/default.nix b/pkgs/tools/security/haveged/default.nix
index 8dff2bbe5d15..2386bb90d1ac 100644
--- a/pkgs/tools/security/haveged/default.nix
+++ b/pkgs/tools/security/haveged/default.nix
@@ -38,5 +38,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ domenkozar ];
     platforms = platforms.unix;
+    badPlatforms = platforms.darwin; # fails to build since v1.9.15
   };
 }
