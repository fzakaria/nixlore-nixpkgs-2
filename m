From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.power-profiles-daemon: enable polkit
Date: Wed, 19 Apr 2023 16:30:24 +0000
Message-ID: <227089.patch.35971c397392@nixpkgs.nixlore.dev>
In-Reply-To: <227089@nixpkgs.nixlore.dev>
References: <227089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227089/commits/35971c39739266b347be245281d3d1dc024617df
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is required for the gdbus invocations used to implement
the test, rather than for power-profiles-daemon itself.

Fixes: a813be071ce ("nixos/polkit: don't enable by default")
(cherry picked from commit e6c0587ee5f64bf515a69b6b2ae760008db8fb5f)
---
 nixos/tests/power-profiles-daemon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/power-profiles-daemon.nix b/nixos/tests/power-profiles-daemon.nix
index 278e94711830..c887cde4b829 100644
--- a/nixos/tests/power-profiles-daemon.nix
+++ b/nixos/tests/power-profiles-daemon.nix
@@ -6,6 +6,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
     maintainers = [ mvnetbiz ];
   };
   nodes.machine = { pkgs, ... }: {
+    security.polkit.enable = true;
     services.power-profiles-daemon.enable = true;
     environment.systemPackages = [ pkgs.glib ];
   };
