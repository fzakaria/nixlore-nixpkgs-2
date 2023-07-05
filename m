From: "tarnacious" <tarn@tarnbarford.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nitrocli: init at 0.9.0
Date: Wed, 05 Jul 2023 22:39:02 +0000
Message-ID: <241785.patch.ea5052f5b066@nixpkgs.nixlore.dev>
In-Reply-To: <241785@nixpkgs.nixlore.dev>
References: <241785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241785/commits/ea5052f5b0666068851e7b72c417fdbe07bf585c
X-GitHub-Login: tarnacious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  9 +++
 pkgs/tools/security/nitrocli/default.nix | 72 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 3 files changed, 83 insertions(+)
 create mode 100644 pkgs/tools/security/nitrocli/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 616eadb95473..071f075ccc3a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15952,6 +15952,15 @@
     githubId = 506181;
     name = "Peter Marheine";
   };
+  tarnacious = {
+    name = "Tarn Barford";
+    email = "tarn@tarnbarford.net";
+    github = "tarnacious";
+    githubId = 170085;
+    keys = [{
+      fingerprint = "93AF D786 C784 F7A6 6206  969E 02A7 0172 0778 ECD5";
+    }];
+  };
   tasmo = {
     email = "tasmo@tasmo.de";
     github = "tasmo";
diff --git a/pkgs/tools/security/nitrocli/default.nix b/pkgs/tools/security/nitrocli/default.nix
new file mode 100644
index 000000000000..d8dad442172c
--- /dev/null
+++ b/pkgs/tools/security/nitrocli/default.nix
@@ -0,0 +1,72 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, installShellFiles
+, hidapi
+, python3
+, bashInteractive
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nitrocli";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "d-e-s-o";
+    repo = "nitrocli";
+    rev = "7991b9cb4a8fee2ea5ffd11f6fed2bd7f5cded21";
+    sha256 = "0xy169qf5vckvzx48lmkcpd83pw5crnvfl8a7p5wp2cbkrl60pnc";
+  };
+
+  cargoHash = "sha256-sEM8aznsz5tw9W/N2ZtCpPY8SqOEUBS+WG7V26Qms0g=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  buildInputs = [
+    hidapi
+  ];
+
+  # Some patches are required for three of the tests to pass. Alternatively the
+  # build will succeed if these three tests are skipped.
+  prePatch = ''
+     pythonInterpreterEscaped=$(echo ${python3}/bin/python3 | sed 's/\//\\\//g')
+     sed -i "s/\/usr\/bin\/env python/$pythonInterpreterEscaped/" src/tests/run.rs
+
+     bashInterpreterEscaped=$(echo ${bashInteractive}/bin/bash | sed 's/\//\\\//g')
+     sed -i "s/process::Command::new(\"bash\")/process::Command::new(\"$bashInterpreterEscaped\")/" var/shell-complete.rs
+  '';
+
+  # Instead of applying the patches above, these tests can skipped.
+  #checkFlags = [
+  #  # these tests require a python shebang to substituted
+  #  "--skip=tests::run::extension"
+  #  "--skip=tests::run::extension_failure"
+
+  #  # this test requires a command to run bash to be substituted
+  #  "--tests::complete_all_the_things"
+  #];
+
+  postInstall = ''
+    installManPage doc/nitrocli.1
+
+    installShellCompletion --cmd nitrocli \
+     --bash <($out/bin/shell-complete bash) \
+     --fish <($out/bin/shell-complete fish) \
+     --zsh <($out/bin/shell-complete zsh)
+
+    rm $out/bin/shell-complete
+  '';
+
+  meta = {
+    description = "A command line tool for interacting with Nitrokey devices";
+    homepage = "https://github.com/d-e-s-o/nitrocli";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.tarnacious ];
+    # There are reports of sucess and problems on darwin. It sounds like this
+    # could be solved with Nix but it's currently only supported on Linux.
+    # https://github.com/d-e-s-o/nitrocli/issues/1
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e84d0716f4c..91c560342448 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40892,6 +40892,8 @@ with pkgs;
 
   nitrokey-app = libsForQt5.callPackage ../tools/security/nitrokey-app { };
 
+  nitrocli = callPackage ../tools/security/nitrocli { };
+
   fpm2 = callPackage ../tools/security/fpm2 { };
 
   simplenote = callPackage ../applications/misc/simplenote { };
