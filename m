From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake.nix expose forAllSystems
Date: Tue, 27 Dec 2022 21:01:12 +0000
Message-ID: <208020.patch.2c3575249a4f@nixpkgs.nixlore.dev>
In-Reply-To: <208020@nixpkgs.nixlore.dev>
References: <208020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208020/commits/2c3575249a4fe32c3d9e088cff8526b9dd5c2ab8
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows flake users to use nixpkgs.lib.forAllSystems
---
 flake.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/flake.nix b/flake.nix
index f9442d8ea2d2..d029b8e8457e 100644
--- a/flake.nix
+++ b/flake.nix
@@ -18,6 +18,8 @@
 
         nixos = import ./nixos/lib { lib = final; };
 
+        inherit forAllSystems;
+
         nixosSystem = args:
           import ./nixos/lib/eval-config.nix (
             args // {
