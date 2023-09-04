From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] eris-go: 20230729 -> 20230904
Date: Mon, 04 Sep 2023 16:17:33 +0000
Message-ID: <253286.patch.319a41e8b076@nixpkgs.nixlore.dev>
In-Reply-To: <253286@nixpkgs.nixlore.dev>
References: <253286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253286/commits/319a41e8b07671ca4e281698383b55374b458a35
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/eris-go/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/eris-go/default.nix b/pkgs/servers/eris-go/default.nix
index fa2517b9ba2a1..dc7eace7ca3e4 100644
--- a/pkgs/servers/eris-go/default.nix
+++ b/pkgs/servers/eris-go/default.nix
@@ -2,20 +2,22 @@
 
 buildGoModule rec {
   pname = "eris-go";
-  version = "20230729";
+  version = "20230904";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "eris";
     repo = "eris-go";
     rev = version;
-    hash = "sha256-yFWmfWmlGL4fC36XsjO/ao/v8FVI20EpXSblZ0EcosI=";
+    hash = "sha256-HwXjF0VypN2AktYA3jNuVPmParZDYxQcZcJPrEDAFTU=";
   };
 
   vendorHash = "sha256-Z6rirsiiBzH0herQAkxZp1Xr++489qNoiD4fqoLt9/A=";
 
   passthru.tests = { inherit (nixosTests) eris-server; };
 
+  skipNetworkTests = true;
+
   meta = src.meta // {
     description = "Implementation of ERIS for Go";
     homepage = "https://codeberg.org/eris/eris-go";
