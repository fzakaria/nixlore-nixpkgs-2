From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dconf: support cross compilation
Date: Mon, 14 Aug 2023 10:33:35 +0000
Message-ID: <249093.patch.bbc6068cc4cc@nixpkgs.nixlore.dev>
In-Reply-To: <249093@nixpkgs.nixlore.dev>
References: <249093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249093/commits/bbc6068cc4cc2835eb78af83e84cad2d67c2c795
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when cross compiling, `${pkgs.dconf}` represents the host dconf and
isn't guaranteed to be executable by the build platform. placing `dconf`
in `nativeBuildInputs` and invoking it by name guarantees us a `dconf`
which is executable by the build platform.
---
 nixos/modules/programs/dconf.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
index 7261a143528f..a4b5b981973f 100644
--- a/nixos/modules/programs/dconf.nix
+++ b/nixos/modules/programs/dconf.nix
@@ -7,6 +7,7 @@ let
   cfgDir = pkgs.symlinkJoin {
     name = "dconf-system-config";
     paths = map (x: "${x}/etc/dconf") cfg.packages;
+    nativeBuildInputs = [ pkgs.dconf ];
     postBuild = ''
       mkdir -p $out/profile
       mkdir -p $out/db
@@ -19,7 +20,7 @@ let
         ) cfg.profiles
       )
     ) + ''
-      ${pkgs.dconf}/bin/dconf update $out/db
+      dconf update $out/db
     '';
   };
 in
