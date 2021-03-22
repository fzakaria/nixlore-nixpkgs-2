From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xandikos: add passthru.tests
Date: Mon, 22 Mar 2021 17:26:34 +0000
Message-ID: <117252.patch.1ed8af4b9928@nixpkgs.nixlore.dev>
In-Reply-To: <117252@nixpkgs.nixlore.dev>
References: <117252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117252/commits/1ed8af4b9928f0460358a2b05b71c8bb09df02d2
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/xandikos/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/xandikos/default.nix b/pkgs/servers/xandikos/default.nix
index d5af58e88e01..b29151911a63 100644
--- a/pkgs/servers/xandikos/default.nix
+++ b/pkgs/servers/xandikos/default.nix
@@ -1,6 +1,7 @@
 { lib
 , fetchFromGitHub
 , python3Packages
+, nixosTests
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -24,6 +25,8 @@ python3Packages.buildPythonApplication rec {
     prometheus_client
   ];
 
+  passthru.tests.xandikos = nixosTests.xandikos;
+
   meta = with lib; {
     description = "Lightweight CalDAV/CardDAV server";
     homepage = "https://github.com/jelmer/xandikos";
