From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weavon: init at 0.3.1
Date: Mon, 14 Dec 2026 02:43:54 +0000
Message-ID: <602159.patch.3d928b8542d2@nixpkgs.nixlore.dev>
In-Reply-To: <602159@nixpkgs.nixlore.dev>
References: <602159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602159/commits/3d928b8542d2e8b717677ccb256ba84ab9fb47df
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/by-name/we/weavon/package.nix | 71 ++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/we/weavon/package.nix

diff --git a/pkgs/by-name/we/weavon/package.nix b/pkgs/by-name/we/weavon/package.nix
new file mode 100644
index 000000000000..361c2886f50c
--- /dev/null
+++ b/pkgs/by-name/we/weavon/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "weavon";
+  version = "0.3.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "weavon";
+    repo = "weavon";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ewP8bJMkeHtR9SvGiU9QKZhrlG3qXNgPLr67Bbrclbg=";
+  };
+
+  cargoHash = "sha256-bN9hqzqZ2B6GrTUAe1hleY52cZIOqv6JtAU8wveXlNE=";
+
+  cargoBuildFlags = [
+    "--package"
+    "weavon-cli"
+  ];
+
+  cargoTestFlags = finalAttrs.cargoBuildFlags ++ [
+    "--lib"
+    "--bins"
+  ];
+
+  checkFlags = [
+    # fail because "/ is owned by nobody"
+    "--skip=native::trust::tests::the_guard_checks_the_bytes_that_the_caller_runs_and_not_the_file"
+    "--skip=native::trust::tests::the_rule_check_of_a_program_comes_before_its_hash"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd weavon \
+      --bash <($out/bin/weavon completions bash) \
+      --fish <($out/bin/weavon completions fish) \
+      --zsh <($out/bin/weavon completions zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pandoc-compatible document converter written in Rust";
+    longDescription = ''
+      Weavon is a fast, single-binary document converter and publishing tool written in Rust.
+      It turns Markdown, Word, HTML, LaTeX, PDF, and dozens of other formats into each other,
+      and it works as a drop-in replacement for Pandoc.
+    '';
+    homepage = "https://weavon.org";
+    changelog = "https://github.com/weavon/weavon/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ haansn08 ];
+    mainProgram = "weavon";
+  };
+})
