From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/vaultwarden: add test for backup script
Date: Thu, 27 Jul 2023 20:05:46 +0000
Message-ID: <245781.patch.ba136ce2e53d@nixpkgs.nixlore.dev>
In-Reply-To: <245781@nixpkgs.nixlore.dev>
References: <245781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245781/commits/ba136ce2e53d86eac89abbba477f32f601e83069
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vaultwarden.nix | 244 +++++++++++++++++++++---------------
 1 file changed, 143 insertions(+), 101 deletions(-)

diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
index 9d2f0e6ab060..6a537f345b9f 100644
--- a/nixos/tests/vaultwarden.nix
+++ b/nixos/tests/vaultwarden.nix
@@ -24,6 +24,71 @@ let
 
   storedPassword = "seeeecret";
 
+  testRunner = pkgs.writers.writePython3Bin "test-runner"
+    {
+      libraries = [ pkgs.python3Packages.selenium ];
+      flakeIgnore = [
+        "E501"
+      ];
+    } ''
+
+    from selenium.webdriver.common.by import By
+    from selenium.webdriver import Firefox
+    from selenium.webdriver.firefox.options import Options
+    from selenium.webdriver.support.ui import WebDriverWait
+    from selenium.webdriver.support import expected_conditions as EC
+
+    options = Options()
+    options.add_argument('--headless')
+    driver = Firefox(options=options)
+
+    driver.implicitly_wait(20)
+    driver.get('http://localhost/#/register')
+
+    wait = WebDriverWait(driver, 10)
+
+    wait.until(EC.title_contains("Create account"))
+
+    driver.find_element(By.CSS_SELECTOR, 'input#register-form_input_email').send_keys(
+        '${userEmail}'
+    )
+    driver.find_element(By.CSS_SELECTOR, 'input#register-form_input_name').send_keys(
+        'A Cat'
+    )
+    driver.find_element(By.CSS_SELECTOR, 'input#register-form_input_master-password').send_keys(
+        '${userPassword}'
+    )
+    driver.find_element(By.CSS_SELECTOR, 'input#register-form_input_confirm-master-password').send_keys(
+        '${userPassword}'
+    )
+    if driver.find_element(By.CSS_SELECTOR, 'input#checkForBreaches').is_selected():
+        driver.find_element(By.CSS_SELECTOR, 'input#checkForBreaches').click()
+
+    driver.find_element(By.XPATH, "//button[contains(., 'Create account')]").click()
+
+    wait.until_not(EC.title_contains("Create account"))
+
+    driver.find_element(By.XPATH, "//button[contains(., 'Continue')]").click()
+
+    driver.find_element(By.CSS_SELECTOR, 'input#login_input_master-password').send_keys(
+        '${userPassword}'
+    )
+    driver.find_element(By.XPATH, "//button[contains(., 'Log in')]").click()
+
+    wait.until(EC.title_contains("Vaults"))
+
+    driver.find_element(By.XPATH, "//button[contains(., 'New item')]").click()
+
+    driver.find_element(By.CSS_SELECTOR, 'input#name').send_keys(
+        'secrets'
+    )
+    driver.find_element(By.CSS_SELECTOR, 'input#loginPassword').send_keys(
+        '${storedPassword}'
+    )
+
+    driver.find_element(By.XPATH, "//button[contains(., 'Save')]").click()
+  '';
+
   makeVaultwardenTest = backend: makeTest {
     name = "vaultwarden-${backend}";
     meta = {
@@ -32,40 +97,42 @@ let
 
     nodes = {
       server = { pkgs, ... }:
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
-              package = pkgs.mariadb;
+        let
+          backendConfig = {
+            mysql = {
+              services.mysql = {
+                enable = true;
+                initialScript = pkgs.writeText "mysql-init.sql" ''
+                  CREATE DATABASE bitwarden;
+                  CREATE USER 'bitwardenuser'@'localhost' IDENTIFIED BY '${dbPassword}';
+                  GRANT ALL ON `bitwarden`.* TO 'bitwardenuser'@'localhost';
+                  FLUSH PRIVILEGES;
+                '';
+                package = pkgs.mariadb;
+              };
+
+              services.vaultwarden.config.databaseUrl = "mysql://bitwardenuser:${dbPassword}@localhost/bitwarden";
+
+              systemd.services.vaultwarden.after = [ "mysql.service" ];
             };
 
-            services.vaultwarden.config.databaseUrl = "mysql://bitwardenuser:${dbPassword}@localhost/bitwarden";
+            postgresql = {
+              services.postgresql = {
+                enable = true;
+                initialScript = pkgs.writeText "postgresql-init.sql" ''
+                  CREATE DATABASE bitwarden;
+                  CREATE USER bitwardenuser WITH PASSWORD '${dbPassword}';
+                  GRANT ALL PRIVILEGES ON DATABASE bitwarden TO bitwardenuser;
+                '';
+              };
 
-            systemd.services.vaultwarden.after = [ "mysql.service" ];
-          };
+              services.vaultwarden.config.databaseUrl = "postgresql://bitwardenuser:${dbPassword}@localhost/bitwarden";
 
-          postgresql = {
-            services.postgresql = {
-              enable = true;
-              initialScript = pkgs.writeText "postgresql-init.sql" ''
-                CREATE USER bitwardenuser WITH PASSWORD '${dbPassword}';
-                CREATE DATABASE bitwarden WITH OWNER bitwardenuser;
-              '';
+              systemd.services.vaultwarden.after = [ "postgresql.service" ];
             };
 
-            services.vaultwarden.config.databaseUrl = "postgresql://bitwardenuser:${dbPassword}@localhost/bitwarden";
-
-            systemd.services.vaultwarden.after = [ "postgresql.service" ];
+            sqlite = { };
           };
-
-          sqlite = { };
-        };
         in
         mkMerge [
           backendConfig.${backend}
@@ -81,75 +148,7 @@ let
 
             networking.firewall.allowedTCPPorts = [ 80 ];
 
-            environment.systemPackages =
-              let
-                testRunner = pkgs.writers.writePython3Bin "test-runner"
-                  {
-                    libraries = [ pkgs.python3Packages.selenium ];
-                    flakeIgnore = [
-                      "E501"
-                    ];
-                  } ''
-
-                  from selenium.webdriver.common.by import By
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
-                  wait.until(EC.title_contains("Create account"))
-
-                  driver.find_element(By.CSS_SELECTOR, 'input#register-form_input_email').send_keys(
-                      '${userEmail}'
-                  )
-                  driver.find_element(By.CSS_SELECTOR, 'input#register-form_input_name').send_keys(
-                      'A Cat'
-                  )
-                  driver.find_element(By.CSS_SELECTOR, 'input#register-form_input_master-password').send_keys(
-                      '${userPassword}'
-                  )
-                  driver.find_element(By.CSS_SELECTOR, 'input#register-form_input_confirm-master-password').send_keys(
-                      '${userPassword}'
-                  )
-                  if driver.find_element(By.CSS_SELECTOR, 'input#checkForBreaches').is_selected():
-                      driver.find_element(By.CSS_SELECTOR, 'input#checkForBreaches').click()
-
-                  driver.find_element(By.XPATH, "//button[contains(., 'Create account')]").click()
-
-                  wait.until_not(EC.title_contains("Create account"))
-
-                  driver.find_element(By.XPATH, "//button[contains(., 'Continue')]").click()
-
-                  driver.find_element(By.CSS_SELECTOR, 'input#login_input_master-password').send_keys(
-                      '${userPassword}'
-                  )
-                  driver.find_element(By.XPATH, "//button[contains(., 'Log in')]").click()
-
-                  wait.until(EC.title_contains("Vaults"))
-
-                  driver.find_element(By.XPATH, "//button[contains(., 'New item')]").click()
-
-                  driver.find_element(By.CSS_SELECTOR, 'input#name').send_keys(
-                      'secrets'
-                  )
-                  driver.find_element(By.CSS_SELECTOR, 'input#loginPassword').send_keys(
-                      '${storedPassword}'
-                  )
-
-                  driver.find_element(By.XPATH, "//button[contains(., 'Save')]").click()
-                '';
-              in
-              [ pkgs.firefox-unwrapped pkgs.geckodriver testRunner ];
-
+            environment.systemPackages = [ pkgs.firefox-unwrapped pkgs.geckodriver testRunner ];
           }
         ];
 
@@ -190,9 +189,52 @@ let
           assert password.strip() == "${storedPassword}"
     '';
   };
+
+  vaultwardenSqliteBackupTest = makeTest {
+    name = "vaultwarden-sqlite-backup";
+
+    nodes = {
+      server = { pkgs, ... }:
+        {
+          services.vaultwarden = {
+            enable = true;
+            dbBackend = "sqlite";
+            backupDir = "/var/lib/bitwarden_rs/backups";
+            config = {
+              rocketAddress = "0.0.0.0";
+              rocketPort = 80;
+            };
+          };
+
+          networking.firewall.allowedTCPPorts = [ 80 ];
+
+          environment.systemPackages = [ pkgs.firefox-unwrapped pkgs.geckodriver testRunner pkgs.sqlite ];
+        };
+    };
+
+    testScript =
+      let
+        stateDir = "/var/lib/bitwarden_rs";
+        backupDir = "/var/lib/bitwarden_rs/backups";
+      in
+      ''
+        start_all()
+        server.wait_for_unit("vaultwarden.service")
+        server.wait_for_open_port(80)
+
+        with subtest("Set up vaultwarden"):
+            server.succeed("PYTHONUNBUFFERED=1 test-runner | systemd-cat -t test-runner")
+
+        with subtest("Run the backup script"):
+            server.start_job("backup-vaultwarden.service")
+
+        with subtest("Check that backup exists"):
+            server.succeed('[ -d "${backupDir}" ]')
+            server.succeed('[ -f "${backupDir}/db.sqlite3" ]')
+      '';
+  };
 in
-builtins.listToAttrs (
-  map
-    (backend: { name = backend; value = makeVaultwardenTest backend; })
-    backends
-)
+genAttrs backends makeVaultwardenTest // {
+  "sqlite-backup" = vaultwardenSqliteBackupTest;
+}
+
