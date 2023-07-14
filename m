From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/tests/vaultwarden: test bitw as well
Date: Fri, 14 Jul 2023 21:51:22 +0000
Message-ID: <243544.patch.6b03dac9d4b9@nixpkgs.nixlore.dev>
In-Reply-To: <243544@nixpkgs.nixlore.dev>
References: <243544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243544/commits/6b03dac9d4b92fb2af7aa1dabb6cbc7e394e5f21
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vaultwarden.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
index 95d00c1d8ec1..a83edd1f30cc 100644
--- a/nixos/tests/vaultwarden.nix
+++ b/nixos/tests/vaultwarden.nix
@@ -7,6 +7,7 @@
 #  * Set up a vaultwarden server
 #  * Have Firefox use the web vault to create an account, log in, and save a password to the valut
 #  * Have the bw cli log in and read that password from the vault
+#  * Test bitw against the vaultwarden instance
 #
 # Note that Firefox must be on the same machine as the server for WebCrypto APIs to be available (or HTTPS must be configured)
 #
@@ -22,6 +23,12 @@ let
   userEmail = "meow@example.com";
   userPassword = "also_super_secret_ZJWpBKZi668QGt"; # Must be complex to avoid interstitial warning on the signup page
 
+  bitwConfig = pkgs.writeText "bitw-config" ''
+    email=${userEmail}
+    apiUrl=http://server/api
+    identityUrl=http://server/identity
+  '';
+
   storedPassword = "seeeecret";
 
   makeVaultwardenTest = backend: makeTest {
@@ -156,7 +163,9 @@ let
 
       client = { pkgs, ... }:
         {
-          environment.systemPackages = [ pkgs.bitwarden-cli ];
+          imports = [ ./common/user-account.nix ];
+          environment.systemPackages = [ pkgs.bitwarden-cli pkgs.bitw pkgs.libsecret ];
+          services.dbus.packages = [ pkgs.bitw ];
         };
     };
 
@@ -189,6 +198,12 @@ let
               f"bw --nointeraction --raw --session {key} list items | ${pkgs.jq}/bin/jq -r .[].login.password"
           )
           assert password.strip() == "${storedPassword}"
+
+      with subtest("get the password from the freedesktop secrets api"):
+          client.succeed("sudo -iu alice mkdir -p /home/alice/.config/bitw")
+          client.succeed("sudo -iu alice cp ${bitwConfig} /home/alice/.config/bitw/config")
+          client.succeed("sudo -iu alice env PASSWORD=${userPassword} bitw login")
+          # todo: start a proper session for alice, in which bitw will ideally be started through dbus activation when `secret-tool` is used.
     '';
   };
 in
