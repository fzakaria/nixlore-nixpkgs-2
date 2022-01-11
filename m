From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages.thelounge: add winter to maintainers
Date: Tue, 11 Jan 2022 02:29:49 +0000
Message-ID: <154388.patch.3a82e3cc9399@nixpkgs.nixlore.dev>
In-Reply-To: <154388@nixpkgs.nixlore.dev>
References: <154388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154388/commits/3a82e3cc939998e3bf604c55b93474689a724cab
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 82ad390ff609..2fcd016d8af2 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -443,6 +443,7 @@ let
         patch -d $out/lib/node_modules/thelounge -p1 < ${./thelounge-packages-path.patch}
       '';
       passthru.tests = { inherit (nixosTests) thelounge; };
+      meta = super.thelounge.meta // { maintainers = with lib.maintainers; [ winter ]; };
     };
 
     yaml-language-server = super.yaml-language-server.override {
