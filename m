From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/tests: add pwquality test
Date: Mon, 07 Feb 2022 22:15:35 +0000
Message-ID: <158513.patch.a1e226bb975f@nixpkgs.nixlore.dev>
In-Reply-To: <158513@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513/commits/a1e226bb975f4b8a9fece4af843df69a944097cb
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                |   1 +
 nixos/tests/pam/pam-pwquality.nix        | 132 +++++++++++++++++++++++
 pkgs/by-name/li/libpwquality/package.nix |   6 ++
 3 files changed, 139 insertions(+)
 create mode 100644 nixos/tests/pam/pam-pwquality.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7ef0a3a4a368..c7033d8b0a24 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1154,6 +1154,7 @@ in
   pam-file-contents = runTest ./pam/pam-file-contents.nix;
   pam-lastlog = runTest ./pam/pam-lastlog.nix;
   pam-oath-login = runTest ./pam/pam-oath-login.nix;
+  pam-pwquality = runTest ./pam/pam-pwquality.nix;
   pam-u2f = runTest ./pam/pam-u2f.nix;
   pam-ussh = runTest ./pam/pam-ussh.nix;
   pam-zfs-key = runTest ./pam/zfs-key.nix;
diff --git a/nixos/tests/pam/pam-pwquality.nix b/nixos/tests/pam/pam-pwquality.nix
new file mode 100644
index 000000000000..a3d2c8a30dd1
--- /dev/null
+++ b/nixos/tests/pam/pam-pwquality.nix
@@ -0,0 +1,132 @@
+{ lib, ... }:
+let
+  # matches settings in pwquality format unit tests, keep in sync
+  settings = {
+    minlen = 10;
+
+    # require each class: lowercase uppercase digit and symbol/other
+    minclass = 4;
+
+    badwords = [
+      "foobar"
+      "hunter42"
+      "password"
+    ];
+
+    enforce_for_root = true;
+  };
+in
+{
+  name = "pam-pwquality";
+
+  nodes.machine = {
+    security.pam.pwquality = {
+      enable = true;
+      inherit settings;
+    };
+  };
+
+  nodes.machine_global_conf = {
+    security.pwquality = {
+      writeGlobalSettings = true;
+      inherit settings;
+    };
+  };
+
+  # only runs when entering a new password so not necessary to test login with
+  # existing password that violates rules
+  testScript = ''
+    import re
+
+    # Helper functions
+
+    def expect_contains(cmdOut, expectedOut):
+      assert (expectedOut in cmdOut), f"\nExpected:\n{expectedOut}\nWithin:\n{cmdOut}"
+
+    def login_as_alice(pw):
+      machine.wait_until_tty_matches(1, "login: ")
+      machine.send_chars("alice\n")
+      machine.wait_until_tty_matches(1, "Password: ")
+      machine.send_chars(f"{pw}\n")
+      machine.wait_until_tty_matches(1, r"alice\@machine")
+
+
+    def logout():
+      machine.send_chars("logout\n")
+      machine.wait_until_tty_matches(1, "login: ")
+
+    gen_change_pw_command = lambda pw: f"(echo '{pw}'; echo '{pw}') | passwd alice 2>&1"
+    test_change_pw_succeed = lambda pw: machine.succeed(gen_change_pw_command(pw))
+    test_change_pw_fail = lambda pw: machine.fail(gen_change_pw_command(pw))
+
+
+    # Consts
+
+    short_password_error = "BAD PASSWORD: The password is shorter than 10 characters"
+    missing_class_error = "BAD PASSWORD: The password contains less than 4 character classes"
+    banned_word_error = "BAD PASSWORD: The password contains forbidden words in some form"
+    password_change_success = "password updated successfully"
+
+    pwquality_conf = "/etc/security/pwquality.conf"
+
+    # "fake" passwords purely for testing
+    # if these are your passwords please change them :)
+    pw = "aB2$Nk4AW2"
+    long_pw = "Nk4AW2wDkrXgcrNftdpKHpwqkRff7db@!96ubQCf-4H2q!d@9vP_EzAt@p*W*QqP"
+
+    minlen = ${toString settings.minlen}
+    banned_words = [ ${lib.concatStringsSep ", " (builtins.map (str: "\"${str}\"") settings.badwords)} ]
+
+
+    # Testing
+    machine_global_conf.wait_for_unit("multi-user.target")
+    with subtest(f"{pwquality_conf} is configured as expected"):
+      machine_global_conf.succeed(f"egrep '^minlen = {minlen}$' {pwquality_conf}")
+      machine_global_conf.succeed(f"egrep '^enforce_for_root$' {pwquality_conf}")
+      print(machine_global_conf.succeed(f"cat {pwquality_conf}"))
+      for banned_word in banned_words:
+        machine_global_conf.succeed(rf"egrep '^badwords =.*\s{banned_word}(\s.*|$)$' {pwquality_conf}")
+
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("useradd -m alice")
+
+    with subtest("/etc/pam.d is configured as expected"):
+      machine.succeed("egrep 'password required .*/lib/security/pam_pwquality.so' /etc/pam.d/ -R")
+
+
+    with subtest("Test configuring passwords"):
+      with subtest("Fail with complex but short password"):
+        # good password shortened
+        expect_contains(test_change_pw_fail(pw[:9]), short_password_error)
+
+      with subtest("Fail with missing character type"):
+        with subtest("No lowercase"):
+          # good password all upper
+          expect_contains(test_change_pw_fail(pw.upper()), missing_class_error)
+        with subtest("No uppercase"):
+          # good password all lower
+          expect_contains(test_change_pw_fail(pw.lower()), missing_class_error)
+        with subtest("No digits"):
+          # good password no digets
+          expect_contains(test_change_pw_fail(re.sub(r"\d", "Z", pw)), missing_class_error)
+        with subtest("No symbols"):
+          # good password no symbols
+          expect_contains(test_change_pw_fail(pw.replace("$", "Z")), missing_class_error)
+
+      with subtest("Fail with banned words"):
+        for banned_word in banned_words:
+          expect_contains(test_change_pw_fail(pw + banned_word), banned_word_error)
+          expect_contains(test_change_pw_fail(banned_word + pw), banned_word_error)
+          expect_contains(test_change_pw_fail(pw[:5] + banned_word + pw[5:]), banned_word_error)
+
+      with subtest("Pass with sufficient passwords"):
+        expect_contains(test_change_pw_succeed(pw), password_change_success)
+        login_as_alice(pw)
+        logout()
+
+        expect_contains(test_change_pw_succeed(long_pw), password_change_success)
+        login_as_alice(long_pw)
+        logout()
+
+  '';
+}
diff --git a/pkgs/by-name/li/libpwquality/package.nix b/pkgs/by-name/li/libpwquality/package.nix
index 6cb79b823a18..9e3e7d8cfd05 100644
--- a/pkgs/by-name/li/libpwquality/package.nix
+++ b/pkgs/by-name/li/libpwquality/package.nix
@@ -10,6 +10,8 @@
   pam,
   enablePython ? false,
   python3,
+
+  nixosTests,
 }:
 
 # python binding generates a shared library which are unavailable with musl build
@@ -83,6 +85,10 @@ stdenv.mkDerivation rec {
       # leave for now to avoid rebuilds on !enablePython before 24.11 fully lands
       [ "--disable-python-bindings" ];
 
+  passthru.tests = {
+    pam = nixosTests.pam-pwquality;
+  };
+
   meta = with lib; {
     homepage = "https://github.com/libpwquality/libpwquality";
     description = "Password quality checking and random password generation library";
