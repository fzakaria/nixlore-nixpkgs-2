From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.mjolnir: fix eval
Date: Fri, 08 Jul 2022 19:48:43 +0000
Message-ID: <180761.patch.9623aac5bfeb@nixpkgs.nixlore.dev>
In-Reply-To: <180761@nixpkgs.nixlore.dev>
References: <180761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180761/commits/9623aac5bfebae789ee118323007a4979c497c66
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken by a bad merge, where the same attribute was added
separately in two different places.

Fixes: ef895f6b434 ("Merge pull request #173239 from jojosch/mjolnir-update")
---
 nixos/tests/matrix/mjolnir.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/matrix/mjolnir.nix b/nixos/tests/matrix/mjolnir.nix
index 3864f0ff2bb6..cb843e2e9e3e 100644
--- a/nixos/tests/matrix/mjolnir.nix
+++ b/nixos/tests/matrix/mjolnir.nix
@@ -45,7 +45,6 @@ import ../make-test-python.nix (
             enable_registration = true;
             enable_registration_without_verification = true;
             registration_shared_secret = "supersecret-registration";
-            enable_registration_without_verification = true;
 
             listeners = [ {
               # The default but tls=false
