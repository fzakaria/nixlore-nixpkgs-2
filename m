From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib/systems: Clarify on which system we can't emulate
Date: Wed, 28 Sep 2022 13:47:23 +0000
Message-ID: <193336.patch.c6e03568b784@nixpkgs.nixlore.dev>
In-Reply-To: <193336@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336/commits/c6e03568b7840921bd046092b8eeb0f2b8fa3121
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 233174d40831..439f8ac6d617 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -204,7 +204,7 @@ rec {
         emulator = pkgs:
           if (final.emulatorAvailable pkgs)
           then selectEmulator pkgs
-          else throw "Don't know how to run ${final.config} executables.";
+          else throw "Don't know how to run ${final.config} executables on ${pkgs.stdenv.hostPlatform.system}.";
 
     }) // mapAttrs (n: v: v final.parsed) inspect.predicates
       // mapAttrs (n: v: v final.gcc.arch or "default") architectures.predicates
