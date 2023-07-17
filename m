From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tests: use sensible key type for gpg keyring
Date: Mon, 17 Jul 2023 15:50:14 +0000
Message-ID: <243995.patch.5750660f2562@nixpkgs.nixlore.dev>
In-Reply-To: <243995@nixpkgs.nixlore.dev>
References: <243995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243995/commits/5750660f2562b5f095c560a33b80782ac9d1aadc
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone blindly copies this code, at least they have a sensible key
type.
---
 nixos/tests/common/gpg-keyring.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/common/gpg-keyring.nix b/nixos/tests/common/gpg-keyring.nix
index 50b5846b0965..fb8d07b1183e 100644
--- a/nixos/tests/common/gpg-keyring.nix
+++ b/nixos/tests/common/gpg-keyring.nix
@@ -6,10 +6,8 @@ pkgs.runCommand "gpg-keyring" { nativeBuildInputs = [ pkgs.gnupg ]; } ''
   cat > foo <<EOF
     %echo Generating a basic OpenPGP key
     %no-protection
-    Key-Type: DSA
-    Key-Length: 1024
-    Subkey-Type: ELG-E
-    Subkey-Length: 1024
+    Key-Type: EdDSA
+    Key-Curve: ed25519
     Name-Real: Bob Foobar
     Name-Email: bob@foo.bar
     Expire-Date: 0
