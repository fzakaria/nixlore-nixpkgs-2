From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "tcpdump: Filter Darwin from supported platforms (#163888)"
Date: Tue, 15 Mar 2022 15:50:49 +0000
Message-ID: <164282.patch.bee607cc8495@nixpkgs.nixlore.dev>
In-Reply-To: <164282@nixpkgs.nixlore.dev>
References: <164282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164282/commits/bee607cc8495a307228a7647ec86bfa176e7e3a9
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit dab246af156c62045b4622f61e9092c0a26562a2.
---
 pkgs/tools/networking/tcpdump/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/tcpdump/default.nix b/pkgs/tools/networking/tcpdump/default.nix
index cdb33ab1f1ab..6726e5b751ab 100644
--- a/pkgs/tools/networking/tcpdump/default.nix
+++ b/pkgs/tools/networking/tcpdump/default.nix
@@ -27,6 +27,5 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     maintainers = with maintainers; [ globin ];
     platforms = platforms.unix;
-    badPlatforms = platforms.darwin;
   };
 }
