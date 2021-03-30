From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden_rs: remove failing integration test
Date: Tue, 30 Mar 2021 14:10:11 +0000
Message-ID: <118072.patch.ba68d3c8e507@nixpkgs.nixlore.dev>
In-Reply-To: <118072@nixpkgs.nixlore.dev>
References: <118072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118072/commits/ba68d3c8e507c7c27d6a8b30dd4a2cf7ebcbc869
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test is hitting a timeout because it's trying to build
firefox-unwrapped. The idea is good, test that the web service works with
different database backends, but building firefox is way too big a task for a
small service like this.

Here's the logs from one of the failing tests:

https://hydra.nixos.org/build/140338120

From the looks of it, the only other test to use firefox-unwrapped and selenium
in the same way is nginx-etag, which also times out:

https://hydra.nixos.org/build/140337879

If there is no alternative way of automating the integration tests, I therefore
propose that we delete them. Right now, the only purpose they serve is to block
newer releases on unstable.
---
 nixos/tests/all-tests.nix |   1 -
 nixos/tests/bitwarden.nix | 189 --------------------------------------
 2 files changed, 190 deletions(-)
 delete mode 100644 nixos/tests/bitwarden.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 65c7d84ee644..8bb060c1e026 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -38,7 +38,6 @@ in
   bind = handleTest ./bind.nix {};
   bitcoind = handleTest ./bitcoind.nix {};
   bittorrent = handleTest ./bittorrent.nix {};
-  bitwarden = handleTest ./bitwarden.nix {};
   blockbook-frontend = handleTest ./blockbook-frontend.nix {};
   boot = handleTestOn ["x86_64-linux"] ./boot.nix {}; # syslinux is unsupported on aarch64
   boot-stage1 = handleTest ./boot-stage1.nix {};
diff --git a/nixos/tests/bitwarden.nix b/nixos/tests/bitwarden.nix
deleted file mode 100644
index 3813a1f70f96..000000000000
--- a/nixos/tests/bitwarden.nix
+++ /dev/null
@@ -1,189 +0,0 @@
-{ system ? builtins.currentSystem
-, config ? { }
-, pkgs ? import ../.. { inherit system config; }
-}:
-
-# These tests will:
-#  * Set up a bitwarden-rs server
-#  * Have Firefox use the web vault to create an account, log in, and save a password to the valut
-#  * Have the bw cli log in and read that password from the vault
-#
-# Note that Firefox must be on the same machine as the server for WebCrypto APIs to be available (or HTTPS must be configured)
-#
-# The same tests should work without modification on the official bitwarden server, if we ever package that.
-
-with import ../lib/testing-python.nix { inherit system pkgs; };
-with pkgs.lib;
-let
-  backends = [ "sqlite" "mysql" "postgresql" ];
-
-  dbPassword = "please_dont_hack";
-
-  userEmail = "meow@example.com";
-  userPassword = "also_super_secret_ZJWpBKZi668QGt"; # Must be complex to avoid interstitial warning on the signup page
-
-  storedPassword = "seeeecret";
-
-  makeBitwardenTest = backend: makeTest {
-    name = "bitwarden_rs-${backend}";
-    meta = {
-      maintainers = with pkgs.lib.maintainers; [ jjjollyjim ];
-    };
-
-    nodes = {
-      server = { pkgs, ... }:
-        let backendConfig = {
-          mysql = {
-            services.mysql = {
-              enable = true;
-              initialScript = pkgs.writeText "mysql-init.sql" ''
-                CREATE DATABASE bitwarden;
-                CREATE USER 'bitwardenuser'@'localhost' IDENTIFIED BY '${dbPassword}';
-                GRANT ALL ON `bitwarden`.* TO 'bitwardenuser'@'localhost';
-                FLUSH PRIVILEGES;
-              '';
-              package = pkgs.mysql;
-            };
-
-            services.bitwarden_rs.config.databaseUrl = "mysql://bitwardenuser:${dbPassword}@localhost/bitwarden";
-
-            systemd.services.bitwarden_rs.after = [ "mysql.service" ];
-          };
-
-          postgresql = {
-            services.postgresql = {
-              enable = true;
-              initialScript = pkgs.writeText "postgresql-init.sql" ''
-                CREATE DATABASE bitwarden;
-                CREATE USER bitwardenuser WITH PASSWORD '${dbPassword}';
-                GRANT ALL PRIVILEGES ON DATABASE bitwarden TO bitwardenuser;
-              '';
-            };
-
-            services.bitwarden_rs.config.databaseUrl = "postgresql://bitwardenuser:${dbPassword}@localhost/bitwarden";
-
-            systemd.services.bitwarden_rs.after = [ "postgresql.service" ];
-          };
-
-          sqlite = { };
-        };
-        in
-        mkMerge [
-          backendConfig.${backend}
-          {
-            services.bitwarden_rs = {
-              enable = true;
-              dbBackend = backend;
-              config.rocketPort = 80;
-            };
-
-            networking.firewall.allowedTCPPorts = [ 80 ];
-
-            environment.systemPackages =
-              let
-                testRunner = pkgs.writers.writePython3Bin "test-runner"
-                  {
-                    libraries = [ pkgs.python3Packages.selenium ];
-                  } ''
-                  from selenium.webdriver import Firefox
-                  from selenium.webdriver.firefox.options import Options
-                  from selenium.webdriver.support.ui import WebDriverWait
-                  from selenium.webdriver.support import expected_conditions as EC
-
-                  options = Options()
-                  options.add_argument('--headless')
-                  driver = Firefox(options=options)
-
-                  driver.implicitly_wait(20)
-                  driver.get('http://localhost/#/register')
-
-                  wait = WebDriverWait(driver, 10)
-
-                  wait.until(EC.title_contains("Create Account"))
-
-                  driver.find_element_by_css_selector('input#email').send_keys(
-                    '${userEmail}'
-                  )
-                  driver.find_element_by_css_selector('input#name').send_keys(
-                    'A Cat'
-                  )
-                  driver.find_element_by_css_selector('input#masterPassword').send_keys(
-                    '${userPassword}'
-                  )
-                  driver.find_element_by_css_selector('input#masterPasswordRetype').send_keys(
-                    '${userPassword}'
-                  )
-                  driver.find_element_by_css_selector('input#acceptPolicies').click()
-
-                  driver.find_element_by_xpath("//button[contains(., 'Submit')]").click()
-
-                  wait.until_not(EC.title_contains("Create Account"))
-
-                  driver.find_element_by_css_selector('input#masterPassword').send_keys(
-                    '${userPassword}'
-                  )
-                  driver.find_element_by_xpath("//button[contains(., 'Log In')]").click()
-
-                  wait.until(EC.title_contains("My Vault"))
-
-                  driver.find_element_by_xpath("//button[contains(., 'Add Item')]").click()
-
-                  driver.find_element_by_css_selector('input#name').send_keys(
-                    'secrets'
-                  )
-                  driver.find_element_by_css_selector('input#loginPassword').send_keys(
-                    '${storedPassword}'
-                  )
-
-                  driver.find_element_by_xpath("//button[contains(., 'Save')]").click()
-                '';
-              in
-              [ pkgs.firefox-unwrapped pkgs.geckodriver testRunner ];
-
-            virtualisation.memorySize = 768;
-          }
-        ];
-
-      client = { pkgs, ... }:
-        {
-          environment.systemPackages = [ pkgs.bitwarden-cli ];
-        };
-    };
-
-    testScript = ''
-      start_all()
-      server.wait_for_unit("bitwarden_rs.service")
-      server.wait_for_open_port(80)
-
-      with subtest("configure the cli"):
-          client.succeed("bw --nointeraction config server http://server")
-
-      with subtest("can't login to nonexistant account"):
-          client.fail(
-              "bw --nointeraction --raw login ${userEmail} ${userPassword}"
-          )
-
-      with subtest("use the web interface to sign up, log in, and save a password"):
-          server.succeed("PYTHONUNBUFFERED=1 test-runner | systemd-cat -t test-runner")
-
-      with subtest("log in with the cli"):
-          key = client.succeed(
-              "bw --nointeraction --raw login ${userEmail} ${userPassword}"
-          ).strip()
-
-      with subtest("sync with the cli"):
-          client.succeed(f"bw --nointeraction --raw --session {key} sync -f")
-
-      with subtest("get the password with the cli"):
-          password = client.succeed(
-              f"bw --nointeraction --raw --session {key} list items | ${pkgs.jq}/bin/jq -r .[].login.password"
-          )
-          assert password.strip() == "${storedPassword}"
-    '';
-  };
-in
-builtins.listToAttrs (
-  map
-    (backend: { name = backend; value = makeBitwardenTest backend; })
-    backends
-)
