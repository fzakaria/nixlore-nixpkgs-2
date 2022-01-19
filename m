From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake.nix: expose forAllSystems
Date: Wed, 19 Jan 2022 19:35:32 +0000
Message-ID: <155709.patch.d5d29f0188db@nixpkgs.nixlore.dev>
In-Reply-To: <155709@nixpkgs.nixlore.dev>
References: <155709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155709/commits/d5d29f0188db3c8dda208fe97ae4878ee9b825f4
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/flake.nix b/flake.nix
index bb76fae486d5..39ce81f4af06 100644
--- a/flake.nix
+++ b/flake.nix
@@ -18,6 +18,7 @@
     in
     {
       lib = lib.extend (final: prev: {
+        inherit forAllSystems;
         nixosSystem = { modules, ... } @ args:
           import ./nixos/lib/eval-config.nix (args // {
             modules =
