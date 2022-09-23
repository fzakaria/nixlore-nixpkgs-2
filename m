From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rabbitmq-server: Use openssl_1_1 to fix config decryption
Date: Fri, 23 Sep 2022 13:51:09 +0000
Message-ID: <192620.patch.59902986aa00@nixpkgs.nixlore.dev>
In-Reply-To: <192620@nixpkgs.nixlore.dev>
References: <192620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192620/commits/59902986aa00c7de9b5293299ebfbf0d7825ab7a
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #192499, nixosTests.rabbitmq

Reverts the openssl upgrade introduced in
0565276a075531b6dad21171de459473dd5e6a27
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 409c9214bcee..7fb5dd5d6d50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23789,6 +23789,7 @@ with pkgs;
   rabbitmq-server = callPackage ../servers/amqp/rabbitmq-server {
     inherit (darwin.apple_sdk.frameworks) AppKit Carbon Cocoa;
     elixir = elixir_1_12;
+    erlang = erlang.override { opensslPackage = openssl_1_1; };
   };
 
   radicale2 = callPackage ../servers/radicale/2.x.nix { };
