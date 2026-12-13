From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] noriskclient-launcher-unwrapped: disable self-update
Date: Sun, 13 Dec 2026 17:35:00 +0000
Message-ID: <601941.patch.a932e57df16b@nixpkgs.nixlore.dev>
In-Reply-To: <601941@nixpkgs.nixlore.dev>
References: <601941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601941/commits/a932e57df16b8e002974424b6eaf92c8604a9fba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 9e7f2c4faf802d39f4ffa05bc4e096d75d75efe1)
---
 .../disable-self-update.patch                   | 17 +++++++++++++++++
 .../noriskclient-launcher-unwrapped/package.nix |  3 +++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/no/noriskclient-launcher-unwrapped/disable-self-update.patch

diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/disable-self-update.patch b/pkgs/by-name/no/noriskclient-launcher-unwrapped/disable-self-update.patch
new file mode 100644
index 000000000000..60e1bf309a77
--- /dev/null
+++ b/pkgs/by-name/no/noriskclient-launcher-unwrapped/disable-self-update.patch
@@ -0,0 +1,17 @@
+--- a/src-tauri/src/utils/updater_utils.rs
++++ b/src-tauri/src/utils/updater_utils.rs
+@@ -121,10 +121,14 @@
+ /// # Returns
+ ///
+ /// * `Result<Option<UpdateCheckResult>>` - Detailed update information with the pending update, or None if up to date.
++#[allow(unreachable_code)]
+ pub async fn check_update_available_detailed(
+     app_handle: &AppHandle,
+     is_beta_channel: bool,
+ ) -> AppResult<Option<UpdateCheckResult>> {
++    // Updates are managed by Nix
++    return Ok(None);
++
+     let current_version = app_handle.package_info().version.to_string();
+     let channel = if is_beta_channel { "Beta" } else { "Stable" };
+ 
diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
index 13260ed5267a..18bb04659ad4 100644
--- a/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/no/noriskclient-launcher-unwrapped/package.nix
@@ -40,6 +40,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # Make the launcher find java from PATH, instead of downloading its own, which is not going to work on NixOS.
     ./java-from-path.patch
+
+    # Make the launcher not update itself, as it would try to install a .deb package with dpkg.
+    ./disable-self-update.patch
   ];
 
   postPatch = ''
