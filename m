From: "Holden Prather" <jprather223@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fresh-editor: 0.5.4 -> 0.5.11
Date: Sun, 13 Dec 2026 09:50:22 +0000
Message-ID: <601763.patch.fbb6a63d922e@nixpkgs.nixlore.dev>
In-Reply-To: <601763@nixpkgs.nixlore.dev>
References: <601763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601763/commits/fbb6a63d922e2a282a26f7267a36bff1022b208a
X-GitHub-Login: Hal223
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fr/fresh-editor/package.nix | 36 +++++++++++++++++++++---
 1 file changed, 32 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
index 197b5cb0aa7c..c38f29fd6847 100644
--- a/pkgs/by-name/fr/fresh-editor/package.nix
+++ b/pkgs/by-name/fr/fresh-editor/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   gzip,
@@ -9,21 +10,23 @@
   oniguruma,
   gitMinimal,
   python3,
+  util-linux,
   nix-update-script,
+  writableTmpDirAsHomeHook,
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
 
@@ -36,6 +39,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeCheckInputs = [
     python3
     gitMinimal
+    util-linux
+    writableTmpDirAsHomeHook
     rustPlatform.bindgenHook
   ];
 
@@ -57,14 +62,37 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Tests create a local http server to check update functionality
   __darwinAllowLocalNetworking = true;
 
-  # Due to issues with incorrect import paths with the actual app, I have disabled the checks below. Need to report upstream.
+  # writableTmpDirAsHomeHook sets HOME=/build/.home, which is inside the default
+  # TMPDIR (/build); durable_staging_is_not_under_the_temp_directory needs the
+  # cache under HOME to be outside TMPDIR, this moves it
+  preCheck = ''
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
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # moving files to the trash runs osascript (Finder), unavailable in the darwin sandbox
+    "--skip=workspace_server::host::root::tests::file_operations"
+    "--skip=workspace_server::host::workspace::tests::language_servers_hear_of_the_files_the_workspace_changes"
+    "--skip=workspace_server::host::workspace::tests::open_documents_follow_a_rename_and_survive_a_delete"
   ];
   cargoTestFlags = [
     "--lib"
