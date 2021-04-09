From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.systemd-binfmt-argv0: test binfmt with preserveArgvZero
Date: Fri, 09 Apr 2021 20:08:44 +0000
Message-ID: <118926.patch.4741eed50fd6@nixpkgs.nixlore.dev>
In-Reply-To: <118926@nixpkgs.nixlore.dev>
References: <118926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118926/commits/4741eed50fd667b290f2d6109534b7355c7fa706
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/systemd-binfmt-argv0.nix | 32 ++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 nixos/tests/systemd-binfmt-argv0.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 58b2ba7fa514..5a9a0c4570b4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -389,6 +389,7 @@ in
   systemd = handleTest ./systemd.nix {};
   systemd-analyze = handleTest ./systemd-analyze.nix {};
   systemd-binfmt = handleTestOn ["x86_64-linux"] ./systemd-binfmt.nix {};
+  systemd-binfmt-argv0 = handleTestOn ["x86_64-linux"] ./systemd-binfmt-argv0.nix {};
   systemd-boot = handleTest ./systemd-boot.nix {};
   systemd-confinement = handleTest ./systemd-confinement.nix {};
   systemd-journal = handleTest ./systemd-journal.nix {};
diff --git a/nixos/tests/systemd-binfmt-argv0.nix b/nixos/tests/systemd-binfmt-argv0.nix
new file mode 100644
index 000000000000..306cf0b05393
--- /dev/null
+++ b/nixos/tests/systemd-binfmt-argv0.nix
@@ -0,0 +1,32 @@
+# Test the default interpreter script correctly handle argv0
+# when `preserveArgvZero` is enabled.
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "systemd-binfmt-argv0";
+  machine = {
+    boot.binfmt.emulatedSystems = [ "aarch64-linux" ];
+    boot.binfmt.registrations."aarch64-linux".preserveArgvZero = true;
+  };
+
+  testScript = let
+    echoArgs = pkgs.pkgsCross.aarch64-multiplatform.runCommandCC "echo-args" {} ''
+      cat >echo.c <<EOF
+      #include <stdio.h>
+      int main(int argc, char **argv) {
+        printf("<");
+        for (int i = 0; i < argc; ++i)
+          printf("%s-", argv[i]);
+        puts(">");
+        return 0;
+      }
+      EOF
+      mkdir -p $out/bin
+      $CC echo.c -o $out/bin/echo -O2
+    '';
+  in ''
+    machine.start()
+    ret = machine.succeed(
+        "exec -a hello ${echoArgs}/bin/echo world"
+    )
+    assert "<hello-world->" in ret, "Got: " + ret
+  '';
+})
