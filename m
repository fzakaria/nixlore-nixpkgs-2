From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems: Add rustc config for aarch64-embedded
Date: Fri, 04 Aug 2023 06:33:40 +0000
Message-ID: <247077.patch.aca7042069b5@nixpkgs.nixlore.dev>
In-Reply-To: <247077@nixpkgs.nixlore.dev>
References: <247077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247077/commits/aca7042069b59a296c4ea2055ae0746eae8ce3a7
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The target aarch64-none-elf is not a valid rustc target, use
aarch64-unknown-none instead.
---
 lib/systems/examples.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 8d9c09561ddb..57d1c2e9cac3 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -206,6 +206,7 @@ rec {
   aarch64-embedded = {
     config = "aarch64-none-elf";
     libc = "newlib";
+    rustc.config = "aarch64-unknown-none";
   };
 
   aarch64be-embedded = {
