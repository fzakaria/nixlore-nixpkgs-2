From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.power-profiles-daemon: enable polkit
Date: Wed, 19 Apr 2023 14:24:47 +0000
Message-ID: <227065.patch.e6c0587ee5f6@nixpkgs.nixlore.dev>
In-Reply-To: <227065@nixpkgs.nixlore.dev>
References: <227065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227065/commits/e6c0587ee5f64bf515a69b6b2ae760008db8fb5f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is required for the gdbus invocations used to implement
the test, rather than for power-profiles-daemon itself.

Fixes: a813be071ce ("nixos/polkit: don't enable by default")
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
