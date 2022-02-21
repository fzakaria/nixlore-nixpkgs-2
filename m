From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bird: change runtstatedir to systemd convention
Date: Mon, 21 Feb 2022 08:46:25 +0000
Message-ID: <161193.patch.a5276e1fbdb1@nixpkgs.nixlore.dev>
In-Reply-To: <161193@nixpkgs.nixlore.dev>
References: <161193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161193/commits/a5276e1fbdb1773554fb882ad4432116b9b4d918
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/bird/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/bird/default.nix b/pkgs/servers/bird/default.nix
index 259367712115..34d1aab3286b 100644
--- a/pkgs/servers/bird/default.nix
+++ b/pkgs/servers/bird/default.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--localstatedir=/var"
+    "--runstatedir=/run/bird"
   ];
 
   passthru.tests = nixosTests.bird;
