From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ncdns: add test to passthru.tests
Date: Sun, 07 Jun 2020 22:29:32 +0000
Message-ID: <89773.patch.8ff681a7caee@nixpkgs.nixlore.dev>
In-Reply-To: <89773@nixpkgs.nixlore.dev>
References: <89773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89773/commits/8ff681a7caeec1b6138f03242823ec95983a066c
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/ncdns/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/dns/ncdns/default.nix b/pkgs/servers/dns/ncdns/default.nix
index 631dd4687a0f..15e400ebad5f 100644
--- a/pkgs/servers/dns/ncdns/default.nix
+++ b/pkgs/servers/dns/ncdns/default.nix
@@ -1,4 +1,4 @@
-{ lib, git, buildGoPackage, fetchFromGitHub, libcap }:
+{ lib, nixosTests, git, buildGoPackage, fetchFromGitHub, libcap }:
 
 buildGoPackage rec {
   pname = "ncdns";
@@ -35,4 +35,7 @@ buildGoPackage rec {
     platforms = platforms.all;
     maintainers = with maintainers; [ rnhmjoj ];
   };
+
+  passthru.tests.ncdns = nixosTests.ncdns;
+
 }
