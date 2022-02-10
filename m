From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nats-server: add nixosTests.nats as passthru test
Date: Thu, 10 Feb 2022 00:32:55 +0000
Message-ID: <158847.patch.810c57990e74@nixpkgs.nixlore.dev>
In-Reply-To: <158847@nixpkgs.nixlore.dev>
References: <158847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158847/commits/810c57990e74e6c3ef2e0a76e282f77f0fd6bd66
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nats-server/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nats-server/default.nix b/pkgs/servers/nats-server/default.nix
index 55090040cd23..695480a05c96 100644
--- a/pkgs/servers/nats-server/default.nix
+++ b/pkgs/servers/nats-server/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
 
 buildGoModule rec {
   pname   = "nats-server";
@@ -15,6 +15,8 @@ buildGoModule rec {
 
   doCheck = false;
 
+  passthru.tests.nats = nixosTests.nats;
+
   meta = with lib; {
     description = "High-Performance server for NATS";
     license = licenses.asl20;
