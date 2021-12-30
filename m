From: =?utf-8?q?Natxo_Cabr=C3=A9?= <natxo.cabre@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbitmq-server: pin elixir_1_12
Date: Thu, 30 Dec 2021 12:23:19 +0000
Message-ID: <152688.patch.226f4817f256@nixpkgs.nixlore.dev>
In-Reply-To: <152688@nixpkgs.nixlore.dev>
References: <152688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152688/commits/226f4817f2564342181ef47b5669b0d9bccabe7c
X-GitHub-Login: keoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RabbitMQ does not yet support current Elixir version in nixpkgs (i.e. Elixir 1.13.1)
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a412cb147232..be28947271f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21675,6 +21675,7 @@ with pkgs;
 
   rabbitmq-server = callPackage ../servers/amqp/rabbitmq-server {
     inherit (darwin.apple_sdk.frameworks) AppKit Carbon Cocoa;
+    elixir = elixir_1_12;
   };
 
   radicale1 = callPackage ../servers/radicale/1.x.nix { };
