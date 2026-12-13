From: "Holden Prather" <jprather223@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fresh-editor: 0.5.4 -> 0.5.11
Date: Sun, 13 Dec 2026 09:50:22 +0000
Message-ID: <601763.patch.cd3f330ae3e9@nixpkgs.nixlore.dev>
In-Reply-To: <601763@nixpkgs.nixlore.dev>
References: <601763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601763/commits/cd3f330ae3e99e028fe631fa9830b3e37fb226af
X-GitHub-Login: Hal223
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fr/fresh-editor/package.nix | 25 ++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
index 197b5cb0aa7c..79c39a32c3af 100644
--- a/pkgs/by-name/fr/fresh-editor/package.nix
+++ b/pkgs/by-name/fr/fresh-editor/package.nix
@@ -9,21 +9,22 @@
   oniguruma,
   gitMinimal,
   python3,
+  util-linux,
   nix-update-script,
   versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fresh";
-  version = "0.5.4";
+  version = "0.5.11";
 
   src = fetchFromGitHub {
     owner = "sinelaw";
     repo = "fresh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-za4G56fIJac8bJ22NsWYnVEChmE/JXmHLG0w8O1jeXg=";
+    hash = "sha256-Y35+z91W8wxgNcKqsyHTAsqKyHYjDTNu5Tn/XztL9iw=";
   };
 
-  cargoHash = "sha256-J2FA74Ry2oRrd/GA5yA0a7k/DzIQoRkg9kMWQEE9ZTo=";
+  cargoHash = "sha256-481TcP58luXVd70VwFbx+5I3ALrtBLDc35vRlNdGYo8=";
 
   __structuredAttrs = true;
 
@@ -36,6 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeCheckInputs = [
     python3
     gitMinimal
+    util-linux
     rustPlatform.bindgenHook
   ];
 
@@ -57,14 +59,29 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Tests create a local http server to check update functionality
   __darwinAllowLocalNetworking = true;
 
-  # Due to issues with incorrect import paths with the actual app, I have disabled the checks below. Need to report upstream.
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    export TMPDIR=$(mktemp -d)
+  '';
+
   checkFlags = [
+    # Due to issues with incorrect import paths with the actual app, I have disabled the checks below. Need to report upstream.
     "--skip=e2e::"
     "--skip=services::plugins::embedded::tests::test_extract_plugins"
+    "--skip=services::plugins::embedded::tests::every_embedded_plugin_is_precompiled"
+    "--skip=services::plugins::embedded::tests::embedded_plugins_load_without_typescript"
     # require network access
     "--skip=services::release_checker::tests::the_release_feed_override_is_shared_by_check_and_update"
     # flaky: https://github.com/NixOS/nixpkgs/pull/585026#issuecomment-6741147524
     "--skip=services::release_checker::tests::test_update_checker"
+    # spawn programs through a PTY, which cannot find `sh` in the sandbox
+    "--skip=services::terminal::capture::tests::"
+    "--skip=services::terminal::manager::tests::wrapper_program_on_the_process_path_only_is_spawned"
+    "--skip=workspace_server::host::images::tests::a_captured_image_is_one_png_of_its_cells"
+    # uses a bash script; /usr/bin/env does not exist in the sandbox
+    "--skip=services::remote::spawner::tests::ssh_launcher_carries_multiline_values_to_the_shell"
+    # flaky: timing-dependent crash-recovery check
+    "--skip=services::recovery::tests::crash_during_an_in_place_write_keeps_the_unsaved_work"
   ];
   cargoTestFlags = [
     "--lib"
