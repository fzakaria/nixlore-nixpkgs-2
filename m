From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] container2wasm: fix version in help output
Date: Mon, 02 Oct 2023 20:31:17 +0000
Message-ID: <258651.patch.9f5a28917fe2@nixpkgs.nixlore.dev>
In-Reply-To: <258651@nixpkgs.nixlore.dev>
References: <258651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258651/commits/9f5a28917fe21f9aa7dbfe45f71379792eca91c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/container2wasm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/container2wasm/default.nix b/pkgs/development/tools/container2wasm/default.nix
index 3db73325b46b..8b98a09cf9a8 100644
--- a/pkgs/development/tools/container2wasm/default.nix
+++ b/pkgs/development/tools/container2wasm/default.nix
@@ -19,6 +19,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
+    "-X=github.com/ktock/container2wasm/version.Version=${version}"
   ];
 
   subPackages = [
