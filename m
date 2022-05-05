From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] testers.nixosTest: Remove redundant system.stateVersion = lib.trivial.release;
Date: Thu, 05 May 2022 10:56:11 +0000
Message-ID: <171647.patch.c3bbe1d9c716@nixpkgs.nixlore.dev>
In-Reply-To: <171647@nixpkgs.nixlore.dev>
References: <171647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171647/commits/c3bbe1d9c716936cd446233b41206f461514c526
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already present in nixos/modules/testing/test-instrumentation.nix,
which is imported by the test framework.
---
 pkgs/build-support/testers/test/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
index 09c50d9b7cb7..30e778cf652e 100644
--- a/pkgs/build-support/testers/test/default.nix
+++ b/pkgs/build-support/testers/test/default.nix
@@ -19,7 +19,6 @@ lib.recurseIntoAttrs {
     nodes.machine = { pkgs, ... }: {
       system.nixos = dummyVersioning;
       environment.systemPackages = [ pkgs.proof-of-overlay-hello figlet ];
-      system.stateVersion = lib.trivial.release;
     };
     testScript = ''
       machine.succeed("hello | figlet >/dev/console")
