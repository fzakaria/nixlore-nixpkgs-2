From: "Robbert Gurdeep Singh" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud: add preInstall and postInstall hook calls
Date: Fri, 21 May 2021 06:34:32 +0000
Message-ID: <123870.patch.fa4aa725084a@nixpkgs.nixlore.dev>
In-Reply-To: <123870@nixpkgs.nixlore.dev>
References: <123870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123870/commits/fa4aa725084aa0253a9ec390eb612d36567e9a5e
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index ea3dbe52a611..3f2b1798a2cb 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -16,8 +16,10 @@ let
     passthru.tests = nixosTests.nextcloud;
 
     installPhase = ''
+      runHook preInstall
       mkdir -p $out/
       cp -R . $out/
+      runHook postInstall
     '';
 
     meta = with lib; {
