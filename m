From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] librsb: exclude Darwin platforms
Date: Thu, 09 Dec 2021 14:47:16 +0000
Message-ID: <149865.patch.53b5a6e29fef@nixpkgs.nixlore.dev>
In-Reply-To: <149865@nixpkgs.nixlore.dev>
References: <149865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149865/commits/53b5a6e29fefa306756dbb58fa0820eff202bac7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failing forever on Hydra
---
 pkgs/development/libraries/librsb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/librsb/default.nix b/pkgs/development/libraries/librsb/default.nix
index fc9e6942020d..52f94e1858ee 100644
--- a/pkgs/development/libraries/librsb/default.nix
+++ b/pkgs/development/libraries/librsb/default.nix
@@ -82,5 +82,6 @@ stdenv.mkDerivation rec {
     license = with licenses; [ lgpl3Plus ];
     maintainers = with maintainers; [ KarlJoad ];
     platforms = platforms.all;
+    badPlatforms = platforms.darwin;
   };
 }
