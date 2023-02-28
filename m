From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixosTests.atuin: support mnemonic key (BIP39)
Date: Tue, 28 Feb 2023 17:22:18 +0000
Message-ID: <218841.patch.aff582bd1f9d@nixpkgs.nixlore.dev>
In-Reply-To: <218841@nixpkgs.nixlore.dev>
References: <218841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218841/commits/aff582bd1f9deb2a1cb7c3c29da5ce22f13c856a
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- quote key in `atuin login`
---
 nixos/tests/atuin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/atuin.nix b/nixos/tests/atuin.nix
index 85213d1e53ea..2bc5494f5556 100644
--- a/nixos/tests/atuin.nix
+++ b/nixos/tests/atuin.nix
@@ -54,7 +54,7 @@ with lib;
     client.execute("echo 'sync_address = \"http://server:${toString testPort}\"' > ~/.config/atuin/config.toml")
 
     # log in to atuin server on client node
-    client.succeed(f"${atuin}/bin/atuin login -u ${testUser} -p ${testPass} -k {key}")
+    client.succeed(f"${atuin}/bin/atuin login -u ${testUser} -p ${testPass} -k \"{key}\"")
 
     # pull records from atuin server
     client.succeed("${atuin}/bin/atuin sync -f")
