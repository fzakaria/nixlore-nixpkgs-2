From: "Vikram Narayanan" <vikram186@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rust-keylime: init at v0.2.2
Date: Sat, 16 Sep 2023 21:38:09 +0000
Message-ID: <255540.patch.9b6a687c216f@nixpkgs.nixlore.dev>
In-Reply-To: <255540@nixpkgs.nixlore.dev>
References: <255540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255540/commits/9b6a687c216f7b5de2b842325ba4ed477436b00c
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rust-keylime/default.nix  | 66 +++++++++++++++++++
 .../rust-keylime/fix-python-env.patch         | 40 +++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 108 insertions(+)
 create mode 100644 pkgs/tools/security/rust-keylime/default.nix
 create mode 100644 pkgs/tools/security/rust-keylime/fix-python-env.patch

diff --git a/pkgs/tools/security/rust-keylime/default.nix b/pkgs/tools/security/rust-keylime/default.nix
new file mode 100644
index 000000000000..4f030e97d07d
--- /dev/null
+++ b/pkgs/tools/security/rust-keylime/default.nix
@@ -0,0 +1,66 @@
+{ lib
+, fetchFromGitHub
+, libarchive
+, openssl
+, pkg-config
+, python3
+, rust
+, rustPlatform
+, tpm2-tss
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rust-keylime";
+  version = "0.2.2";
+
+  src = fetchFromGitHub {
+    owner = "keylime";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-QmqzyhdXVhSv3t+3nNI4mehLEHgjTj3Mm8XXYTjZ0EI=";
+  };
+
+  cargoHash = "sha256-F7251TiQmiATK8RB4++n0esVVj8bvLXWJZ6BKT6OwLQ=";
+
+  patches = [
+    ./fix-python-env.patch
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    python3
+  ];
+
+  buildInputs = [
+    libarchive
+    openssl
+    tpm2-tss
+  ];
+
+  nativeCheckInputs = [
+    rustPlatform.cargoCheckHook
+  ];
+
+  checkInputs = [
+    python3
+  ];
+
+  postPatch = ''
+   patchShebangs keylime-agent/tests/actions/*.py
+   patchShebangs keylime-agent/tests/unzipped/*.py
+  '';
+
+  postInstall = ''
+    mkdir -p "$out/etc/keylime/agent.conf.d/"
+    cp "keylime-agent.conf" "$out/etc/keylime/agent.conf"
+  '';
+
+  meta = with lib; {
+    description = "Rust implementation of the keylime agent";
+    homepage = "https://github.com/keylime/rust-keylime";
+    license = licenses.asl20;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ arkivm ];
+  };
+}
diff --git a/pkgs/tools/security/rust-keylime/fix-python-env.patch b/pkgs/tools/security/rust-keylime/fix-python-env.patch
new file mode 100644
index 000000000000..70554affbd84
--- /dev/null
+++ b/pkgs/tools/security/rust-keylime/fix-python-env.patch
@@ -0,0 +1,40 @@
+diff --git a/keylime-agent/tests/actions/local_action_stand_alone.py b/keylime-agent/tests/actions/local_action_stand_alone.py
+index 50f5a57..b832c3a 100755
+--- a/keylime-agent/tests/actions/local_action_stand_alone.py
++++ b/keylime-agent/tests/actions/local_action_stand_alone.py
+@@ -1,4 +1,4 @@
+-#!/usr/bin/python3
++#!/usr/bin/env python3
+ '''
+ SPDX-License-Identifier: Apache-2.0
+ Copyright 2021 Keylime Authors
+diff --git a/keylime-agent/tests/actions/shim.py b/keylime-agent/tests/actions/shim.py
+index 0d030cc..fa6eed2 100755
+--- a/keylime-agent/tests/actions/shim.py
++++ b/keylime-agent/tests/actions/shim.py
+@@ -1,4 +1,4 @@
+-#!/usr/bin/python3
++#!/usr/bin/env python3
+ '''
+ SPDX-License-Identifier: Apache-2.0
+ Copyright 2021 Keylime Authors
+diff --git a/keylime-agent/tests/unzipped/local_action_rev_script1.py b/keylime-agent/tests/unzipped/local_action_rev_script1.py
+index 40b6da1..60ba437 100755
+--- a/keylime-agent/tests/unzipped/local_action_rev_script1.py
++++ b/keylime-agent/tests/unzipped/local_action_rev_script1.py
+@@ -1,4 +1,4 @@
+-#!/usr/bin/python3
++#!/usr/bin/env python3
+ '''
+ SPDX-License-Identifier: Apache-2.0
+ Copyright 2021 Keylime Authors
+diff --git a/keylime-agent/tests/unzipped/local_action_rev_script2.py b/keylime-agent/tests/unzipped/local_action_rev_script2.py
+index 40b6da1..60ba437 100755
+--- a/keylime-agent/tests/unzipped/local_action_rev_script2.py
++++ b/keylime-agent/tests/unzipped/local_action_rev_script2.py
+@@ -1,4 +1,4 @@
+-#!/usr/bin/python3
++#!/usr/bin/env python3
+ '''
+ SPDX-License-Identifier: Apache-2.0
+ Copyright 2021 Keylime Authors
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52521f25b796..9193fc993d8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2746,6 +2746,8 @@ with pkgs;
 
   rpcs3 = libsForQt5.callPackage ../applications/emulators/rpcs3 { };
 
+  rust-keylime = callPackage ../tools/security/rust-keylime { };
+
   ruffle = callPackage ../applications/emulators/ruffle { };
 
   ryujinx = callPackage ../applications/emulators/ryujinx { };
