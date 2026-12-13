From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] testers.systemdSecurity: init
Date: Sun, 13 Dec 2026 16:47:57 +0000
Message-ID: <601927.patch.86d2c18cdd5b@nixpkgs.nixlore.dev>
In-Reply-To: <601927@nixpkgs.nixlore.dev>
References: <601927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601927/commits/86d2c18cdd5b8890eda2403f36fcf3bea5e0a666
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `pkgs.testers.systemdSecurity`, a test utility that checks a systemd unit's exposure level using `systemd-analyze security`.

Assisted-by: Claude:claude-fable-5-2
---
 doc/build-helpers/testers.chapter.md          | 31 +++++++++
 doc/redirects.json                            | 12 ++++
 pkgs/build-support/testers/default.nix        |  2 +
 .../testers/systemd-security/default.nix      | 65 +++++++++++++++++
 .../testers/systemd-security/tests.nix        | 69 +++++++++++++++++++
 pkgs/build-support/testers/test/default.nix   |  2 +
 6 files changed, 181 insertions(+)
 create mode 100644 pkgs/build-support/testers/systemd-security/default.nix
 create mode 100644 pkgs/build-support/testers/systemd-security/tests.nix

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 313004b0b454..0074572618c0 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -277,6 +277,37 @@ testers.shfmt {
 A derivation that runs `shfmt` on the given script(s), producing an empty output upon success.
 The build will fail if `shfmt` reformats anything.
 
+## `systemdSecurity` {#tester-systemdSecurity}
+
+Run `systemd-analyze security --offline=true` on a systemd unit file, and fail if its exposure level exceeds `maxExposure`.
+
+:::{.example #ex-systemdSecurity}
+# Run `testers.systemdSecurity`
+
+Check a unit of a NixOS test node, without building the system:
+
+```nix
+testers.systemdSecurity {
+  unit = nixosTests.snid.nodes.machine.systemd.units."snid.service".unit;
+  maxExposure = 1.7;
+}
+```
+
+:::
+
+### Inputs {#tester-systemdSecurity-inputs}
+
+`unit` (path-like)
+: The path to the systemd unit file to analyze, or to a directory that contains only that file, such as `systemd.units.<name>.unit` of a NixOS configuration.
+
+`maxExposure` (number)
+: The highest overall exposure level that the unit can have, from `0.0` to `10.0`.
+
+### Return value {#tester-systemdSecurity-return}
+
+A derivation that runs `systemd-analyze security` on the unit, producing an empty output upon success.
+The build fails if the overall exposure level of the unit is higher than `maxExposure`.
+
 ## `testVersion` {#tester-testVersion}
 
 Checks that the output from running a command contains the specified version string in it as a whole word.
diff --git a/doc/redirects.json b/doc/redirects.json
index 84a24e4d9aae..70bff4c833ac 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -137,6 +137,9 @@
   "ex-shfmt": [
     "index.html#ex-shfmt"
   ],
+  "ex-systemdSecurity": [
+    "index.html#ex-systemdSecurity"
+  ],
   "ex-testBuildFailurePrime-doc-example": [
     "index.html#ex-testBuildFailurePrime-doc-example"
   ],
@@ -1026,6 +1029,15 @@
   "tester-shfmt-return": [
     "index.html#tester-shfmt-return"
   ],
+  "tester-systemdSecurity": [
+    "index.html#tester-systemdSecurity"
+  ],
+  "tester-systemdSecurity-inputs": [
+    "index.html#tester-systemdSecurity-inputs"
+  ],
+  "tester-systemdSecurity-return": [
+    "index.html#tester-systemdSecurity-return"
+  ],
   "tester-testBuildFailurePrime": [
     "index.html#tester-testBuildFailurePrime"
   ],
diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 5d9f568d2ed3..ee42afb090a0 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -261,5 +261,7 @@
 
   shfmt = callPackage ./shfmt { };
 
+  systemdSecurity = callPackage ./systemd-security { };
+
   modularServiceCompliance = callPackage ./modular-service-compliance.nix { };
 }
diff --git a/pkgs/build-support/testers/systemd-security/default.nix b/pkgs/build-support/testers/systemd-security/default.nix
new file mode 100644
index 000000000000..fc026f4c72f4
--- /dev/null
+++ b/pkgs/build-support/testers/systemd-security/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  bubblewrap,
+  stdenvNoCC,
+  systemd,
+}:
+# See https://nixos.org/manual/nixpkgs/unstable/#tester-systemdSecurity
+# or doc/build-helpers/testers.chapter.md
+{
+  unit,
+  maxExposure,
+}:
+assert lib.assertMsg (
+  lib.isInt maxExposure || lib.isFloat maxExposure
+) "testers.systemdSecurity: `maxExposure` must be a number";
+assert lib.assertMsg (
+  maxExposure >= 0 && maxExposure <= 10
+) "testers.systemdSecurity: `maxExposure` must be between 0 and 10";
+stdenvNoCC.mkDerivation {
+  __structuredAttrs = true;
+  strictDeps = true;
+  name =
+    let
+      base = baseNameOf unit;
+      # remove store path hashes
+      match = builtins.match "[0-9a-z]{32}-(.*)" base;
+    in
+    "systemd-security-${if match == null then base else lib.head match}";
+  inherit unit;
+  # exposure has one decimal
+  threshold = builtins.floor (maxExposure * 10 + 0.5);
+  dontUnpack = true;
+  nativeBuildInputs = [
+    bubblewrap
+    systemd
+  ];
+  doCheck = true;
+  dontConfigure = true;
+  dontBuild = true;
+  # `systemd-analyze` makes `/run/systemd`, but `/run` is not there in the build sandbox
+  checkPhase = ''
+    runHook preCheck
+    file=$unit
+    if [[ -d $unit ]]; then
+      files=("$unit"/*)
+      if [[ ''${#files[@]} -ne 1 ]]; then
+        echo "testers.systemdSecurity: the directory $unit must contain exactly one unit file" >&2
+        exit 2
+      fi
+      file=''${files[0]}
+    fi
+    bwrap \
+      --ro-bind /nix /nix \
+      --dev-bind /dev /dev \
+      --ro-bind /proc /proc \
+      --tmpfs /run \
+      --tmpfs /tmp \
+      systemd-analyze security --offline=true --threshold="$threshold" --no-pager "$file"
+    runHook postCheck
+  '';
+  installPhase = ''
+    touch "$out"
+  '';
+  meta.platforms = lib.platforms.linux;
+}
diff --git a/pkgs/build-support/testers/systemd-security/tests.nix b/pkgs/build-support/testers/systemd-security/tests.nix
new file mode 100644
index 000000000000..051388442675
--- /dev/null
+++ b/pkgs/build-support/testers/systemd-security/tests.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  runCommand,
+  testers,
+  writeText,
+}:
+let
+  unit = writeText "hardened.service" ''
+    [Service]
+    ExecStart=/bin/true
+    DynamicUser=true
+    CapabilityBoundingSet=
+    PrivateDevices=true
+    PrivateNetwork=true
+    ProtectSystem=strict
+    ProtectHome=true
+    ProtectKernelTunables=true
+    ProtectKernelModules=true
+    ProtectKernelLogs=true
+    ProtectControlGroups=true
+    ProtectClock=true
+    ProtectHostname=true
+    ProtectProc=invisible
+    ProcSubset=pid
+    RestrictAddressFamilies=none
+    RestrictNamespaces=true
+    RestrictRealtime=true
+    LockPersonality=true
+    MemoryDenyWriteExecute=true
+    SystemCallArchitectures=native
+    SystemCallFilter=@system-service
+    SystemCallFilter=~@privileged @resources
+    IPAddressDeny=any
+    UMask=0077
+    DevicePolicy=closed
+  '';
+in
+lib.recurseIntoAttrs {
+  below = testers.systemdSecurity {
+    inherit unit;
+    maxExposure = 1;
+  };
+  directory = testers.systemdSecurity {
+    unit = runCommand "unit-hardened.service" { } ''
+      mkdir "$out"
+      cp ${unit} "$out/hardened.service"
+    '';
+    maxExposure = 1;
+  };
+  directory-two-files = testers.testBuildFailure' {
+    drv = testers.systemdSecurity {
+      unit = runCommand "units" { } ''
+        mkdir "$out"
+        cp ${unit} "$out/a.service"
+        cp ${unit} "$out/b.service"
+      '';
+      maxExposure = 1;
+    };
+    expectedBuilderExitCode = 2;
+    expectedBuilderLogEntries = [ "must contain exactly one unit file" ];
+  };
+  above = testers.testBuildFailure' {
+    drv = testers.systemdSecurity {
+      inherit unit;
+      maxExposure = 0;
+    };
+    expectedBuilderLogEntries = [ "Overall exposure level" ];
+  };
+}
diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
index 739f415d7670..463d6c1904cc 100644
--- a/pkgs/build-support/testers/test/default.nix
+++ b/pkgs/build-support/testers/test/default.nix
@@ -61,6 +61,8 @@ lib.recurseIntoAttrs {
 
   shfmt = pkgs.callPackages ../shfmt/tests.nix { };
 
+  systemdSecurity = pkgs.callPackage ../systemd-security/tests.nix { };
+
   runCommand = lib.recurseIntoAttrs {
     bork = pkgs.python3Packages.bork.tests.pytest-network;
 
