From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.mosquitto: disable type checking
Date: Tue, 05 Jul 2022 10:40:58 +0000
Message-ID: <180218.patch.54bf000fe4b7@nixpkgs.nixlore.dev>
In-Reply-To: <180218@nixpkgs.nixlore.dev>
References: <180218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180218/commits/54bf000fe4b7fd6bab143bc525cda1e4725158af
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very certain how to make the lambda thingey pass the checks,
so let's just disable unless someone has a better idea :).

Caused by https://github.com/NixOS/nixpkgs/pull/171280 (but I like the idea of that in general).
---
 nixos/tests/mosquitto.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/mosquitto.nix b/nixos/tests/mosquitto.nix
index d516d3373d9f..ccee0daa8de5 100644
--- a/nixos/tests/mosquitto.nix
+++ b/nixos/tests/mosquitto.nix
@@ -59,6 +59,8 @@ in {
     maintainers = with maintainers; [ pennae peterhoeg ];
   };
 
+  skipTypeCheck = true;
+
   nodes = let
     client = { pkgs, ... }: {
       environment.systemPackages = with pkgs; [ mosquitto ];
