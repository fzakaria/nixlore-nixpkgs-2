From: "Yurii Matsiuk" <24990891+ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Tue, 05 Oct 2021 09:48:41 +0000
Message-ID: <140589.patch.f12fcc782df1@nixpkgs.nixlore.dev>
In-Reply-To: <140589@nixpkgs.nixlore.dev>
References: <140589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140589/commits/f12fcc782df1dc4a80d3d8c254488453e28a100d
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/ec2-metadata-mock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ec2-metadata-mock/default.nix b/pkgs/development/tools/ec2-metadata-mock/default.nix
index 69737c1147dd..1a2fd8ec0f70 100644
--- a/pkgs/development/tools/ec2-metadata-mock/default.nix
+++ b/pkgs/development/tools/ec2-metadata-mock/default.nix
@@ -1,4 +1,5 @@
 { lib, buildGoModule, fetchFromGitHub }:
+
 buildGoModule rec {
   pname = "ec2-metadata-mock";
   version = "1.9.2";
@@ -13,7 +14,7 @@ buildGoModule rec {
   vendorSha256 = "sha256-uq0gcpFzAcz1HMwI1ZjHykWU93bV2U5kxC/G+J4ob7Q=";
 
   postInstall = ''
-    mv $out/bin/cmd $out/bin/ec2-metadata-mock
+    mv $out/bin/{cmd,ec2-metadata-mock}
   '';
 
   meta = with lib; {
@@ -21,6 +22,5 @@ buildGoModule rec {
     homepage = "https://github.com/aws/amazon-ec2-metadata-mock";
     license = licenses.asl20;
     maintainers = with maintainers; [ ymatsiuk ];
-    platforms = platforms.unix;
   };
 }
