From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Use tags directly
Date: Tue, 26 Oct 2021 14:05:32 +0000
Message-ID: <143020.patch.eeaa9457c6b2@nixpkgs.nixlore.dev>
In-Reply-To: <143020@nixpkgs.nixlore.dev>
References: <143020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143020/commits/eeaa9457c6b2030e670e9d86c7dadd3768020f69
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/zk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/zk/default.nix b/pkgs/applications/office/zk/default.nix
index a326bf854141..1c185a2cf744 100644
--- a/pkgs/applications/office/zk/default.nix
+++ b/pkgs/applications/office/zk/default.nix
@@ -20,10 +20,10 @@ buildGoModule rec {
 
   CGO_ENABLED = 1;
 
-  preBuild = ''buildFlagsArray+=("-tags" "fts5 icu")'';
-
   ldflags = [ "-s" "-w" "-X=main.Build=${version}" ];
 
+  tags = [ "fts5" "icu" ];
+
   meta = with lib; {
     maintainers = with maintainers; [ pinpox ];
     license = licenses.gpl3;
