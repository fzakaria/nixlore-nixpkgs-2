From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] httpx: do not build testing packages
Date: Sat, 29 Apr 2023 11:24:21 +0000
Message-ID: <228900.patch.e4cb5734053a@nixpkgs.nixlore.dev>
In-Reply-To: <228900@nixpkgs.nixlore.dev>
References: <228900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228900/commits/e4cb5734053a737efae5f5edef9fac4a8e8c0848
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/httpx/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/security/httpx/default.nix b/pkgs/tools/security/httpx/default.nix
index 674477524406..420806038774 100644
--- a/pkgs/tools/security/httpx/default.nix
+++ b/pkgs/tools/security/httpx/default.nix
@@ -16,6 +16,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-i/Fvuy9wzXot114BI0rIbLWDW70VEaDKGThTcTZLx1M=";
 
+  subPackages = [ "cmd/httpx" ];
+
+  ldflags = [ "-s" "-w" ];
+
   # Tests require network access
   doCheck = false;
 
