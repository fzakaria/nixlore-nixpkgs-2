From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nebula: add passthru test
Date: Thu, 29 Dec 2022 03:54:03 +0000
Message-ID: <208189.patch.d02d50f5d00f@nixpkgs.nixlore.dev>
In-Reply-To: <208189@nixpkgs.nixlore.dev>
References: <208189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208189/commits/d02d50f5d00f0f2b279ab73084c5ac1061cb2ee1
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/nebula/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/nebula/default.nix b/pkgs/tools/networking/nebula/default.nix
index 521c8ff2f20c..bd99c16be4f6 100644
--- a/pkgs/tools/networking/nebula/default.nix
+++ b/pkgs/tools/networking/nebula/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
 
 buildGoModule rec {
   pname = "nebula";
@@ -17,6 +17,8 @@ buildGoModule rec {
 
   ldflags = [ "-X main.Build=${version}" ];
 
+  passthru.tests.nebula = nixosTests.nebula;
+
   meta = with lib; {
     description = "A scalable overlay networking tool with a focus on performance, simplicity and security";
     longDescription = ''
