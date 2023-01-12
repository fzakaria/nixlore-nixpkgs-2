From: "Airradda" <git@airradda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/stash-bin: init
Date: Thu, 12 Jan 2023 04:57:52 +0000
Message-ID: <210307.patch.6c4ce29f36e8@nixpkgs.nixlore.dev>
In-Reply-To: <210307@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307/commits/6c4ce29f36e85a4981d99ef872b9bfa903b1ecee
X-GitHub-Login: Airradda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/stash-bin.nix | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 nixos/tests/stash-bin.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 070c19eed92b..6916375049e5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -609,6 +609,7 @@ in {
   sslh = handleTest ./sslh.nix {};
   sssd = handleTestOn ["x86_64-linux"] ./sssd.nix {};
   sssd-ldap = handleTestOn ["x86_64-linux"] ./sssd-ldap.nix {};
+  stash-bin = handleTest ./stash-bin.nix {};
   starship = handleTest ./starship.nix {};
   step-ca = handleTestOn ["x86_64-linux"] ./step-ca.nix {};
   stratis = handleTest ./stratis {};
diff --git a/nixos/tests/stash-bin.nix b/nixos/tests/stash-bin.nix
new file mode 100644
index 000000000000..70160705142f
--- /dev/null
+++ b/nixos/tests/stash-bin.nix
@@ -0,0 +1,19 @@
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
+  name = "stash";
+  meta = with pkgs.lib; {
+    maintainers = with maintainers; [ airradda ];
+  };
+
+  nodes.machine = { pkgs, ... }: {
+    services.stash = {
+      enable = true;
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("stash.service")
+    machine.wait_until_succeeds(
+        "curl --fail -L http://localhost:9999/"
+    )
+  '';
+})
