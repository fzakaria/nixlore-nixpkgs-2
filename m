From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eris-go: 20230729 -> 20230914
Date: Fri, 15 Sep 2023 12:43:19 +0000
Message-ID: <255289.patch.e1c5111a10bc@nixpkgs.nixlore.dev>
In-Reply-To: <255289@nixpkgs.nixlore.dev>
References: <255289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255289/commits/e1c5111a10bc6a1c6f37a742d97db4d7914e1c15
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/eris-go/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/eris-go/default.nix b/pkgs/servers/eris-go/default.nix
index fa2517b9ba2a..dc6d72bba342 100644
--- a/pkgs/servers/eris-go/default.nix
+++ b/pkgs/servers/eris-go/default.nix
@@ -2,18 +2,20 @@
 
 buildGoModule rec {
   pname = "eris-go";
-  version = "20230729";
+  version = "20230914";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "eris";
     repo = "eris-go";
     rev = version;
-    hash = "sha256-yFWmfWmlGL4fC36XsjO/ao/v8FVI20EpXSblZ0EcosI=";
+    hash = "sha256-7aEsCQ+bZ//6Z+XXAEHgsAd61L+QgRl77+UtHr/BM1g=";
   };
 
   vendorHash = "sha256-Z6rirsiiBzH0herQAkxZp1Xr++489qNoiD4fqoLt9/A=";
 
+  skipNetworkTests = true;
+
   passthru.tests = { inherit (nixosTests) eris-server; };
 
   meta = src.meta // {
