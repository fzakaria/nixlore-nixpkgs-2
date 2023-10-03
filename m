From: =?utf-8?q?Cl=C3=A9ment_DOUIN?= <clement.douin@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mml: init at 1.0.0
Date: Tue, 03 Oct 2023 08:10:05 +0000
Message-ID: <258758.patch.309b9e3a42cc@nixpkgs.nixlore.dev>
In-Reply-To: <258758@nixpkgs.nixlore.dev>
References: <258758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258758/commits/309b9e3a42cc44da2c1fe334336905f6eef00026
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mml/package.nix | 60 +++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/mm/mml/package.nix

diff --git a/pkgs/by-name/mm/mml/package.nix b/pkgs/by-name/mm/mml/package.nix
new file mode 100644
index 000000000000..9802fa4d6ca9
--- /dev/null
+++ b/pkgs/by-name/mm/mml/package.nix
@@ -0,0 +1,60 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, stdenv
+, installShellFiles
+, installShellCompletions ? stdenv.hostPlatform == stdenv.buildPlatform
+, installManPages ? stdenv.hostPlatform == stdenv.buildPlatform
+, gnupg
+, gpgme
+, enableCompiler ? true
+, enableInterpreter ? true
+, enablePgpCommands ? false
+, enablePgpGpg ? false
+, enablePgpNative ? false
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mml";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "soywod";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-8CFLtmN7CfcXcImRcqIaohT3vWWVfWzEwXIXvmL8MsQ=";
+  };
+
+  cargoSha256 = "35VEYViJJjD5rvaCPRJJSm/8bOO4BZKLOnynH6AQf+o=";
+
+  nativeBuildInputs = lib.optional (installManPages || installShellCompletions) installShellFiles;
+
+  buildInputs = lib.optionals enablePgpGpg [ gnupg gpgme ];
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ ]
+    ++ lib.optional enableCompiler "compiler"
+    ++ lib.optional enableInterpreter "interpreter"
+    ++ lib.optional enablePgpCommands "pgp-commands"
+    ++ lib.optional enablePgpGpg "pgp-gpg"
+    ++ lib.optional enablePgpNative "pgp-native";
+
+  postInstall = lib.optionalString installManPages ''
+    mkdir -p $out/man
+    $out/bin/mml man $out/man
+    installManPage $out/man/*
+  '' + lib.optionalString installShellCompletions ''
+    installShellCompletion --cmd mml \
+      --bash <($out/bin/mml completion bash) \
+      --fish <($out/bin/mml completion fish) \
+      --zsh <($out/bin/mml completion zsh)
+  '';
+
+  meta = with lib; {
+    description = "CLI to compile MML messages to MIME messages and interpret MIME messages as MML messages";
+    homepage = "https://pimalaya.org/mml/";
+    changelog = "https://github.com/soywod/mml/blob/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ soywod ];
+  };
+}
