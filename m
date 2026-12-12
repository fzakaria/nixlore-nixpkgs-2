From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nym-wallet: init at 1.2.24
Date: Sat, 12 Dec 2026 22:11:35 +0000
Message-ID: <601549.patch.7d8d3391cef9@nixpkgs.nixlore.dev>
In-Reply-To: <601549@nixpkgs.nixlore.dev>
References: <601549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601549/commits/7d8d3391cef909e4599e797c00c02545bd269600
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [Nym Wallet](https://nym.com/wallet), a wallet accompanying the
existing `pkgs.nym`.
Includes CLI and GUI.

Assisted-by: claude-opus-5-5
Signed-off-by: cinereal <cinereal@riseup.net>
---
 .../ny/nym-wallet/disable-update-check.patch  |  72 ++++++++++++
 pkgs/by-name/ny/nym-wallet/package.nix        | 111 ++++++++++++++++++
 2 files changed, 183 insertions(+)
 create mode 100644 pkgs/by-name/ny/nym-wallet/disable-update-check.patch
 create mode 100644 pkgs/by-name/ny/nym-wallet/package.nix

diff --git a/pkgs/by-name/ny/nym-wallet/disable-update-check.patch b/pkgs/by-name/ny/nym-wallet/disable-update-check.patch
new file mode 100644
index 000000000000..f9a00e7bd02a
--- /dev/null
+++ b/pkgs/by-name/ny/nym-wallet/disable-update-check.patch
@@ -0,0 +1,72 @@
+--- a/nym-wallet/src-tauri/src/operations/app/version.rs
++++ b/nym-wallet/src-tauri/src/operations/app/version.rs
+@@ -3,62 +3,14 @@
+ 
+ use crate::error::BackendError;
+ use nym_wallet_types::app::AppVersion;
+-use tauri_plugin_updater::UpdaterExt;
+ 
++// remove the update checker, since we use nix
+ #[tauri::command]
+ pub async fn check_version(handle: tauri::AppHandle) -> Result<AppVersion, BackendError> {
+-    log::info!(">>> Getting app version info");
+-
+-    let updater = handle.updater().map_err(|e| {
+-        log::error!("Failed to get updater: {e}");
+-        BackendError::CheckAppVersionError
+-    })?;
+-
+-    // Then check for updates
+-    let update_info = match updater.check().await {
+-        Ok(info) => info,
+-        Err(e) => {
+-            let msg = e.to_string();
+-            // Hosted static JSON must include per-platform `signature` (base64) alongside `url`.
+-            // Legacy manifests with only `url` fail serde in tauri-plugin-updater 2.x.
+-            if msg.contains("missing field") && msg.contains("signature") {
+-                let current_version = handle.package_info().version.to_string();
+-                log::warn!(
+-                    "Updater check skipped: manifest at configured endpoint is not Tauri 2-compatible \
+-                     (missing or invalid `signature` field). Users will not be notified of updates \
+-                     until the hosted updater.json is republished. Error: {msg}"
+-                );
+-                return Ok(AppVersion {
+-                    current_version: current_version.clone(),
+-                    latest_version: current_version,
+-                    is_update_available: false,
+-                });
+-            }
+-            log::error!("An error occurred while checking for app update {e}");
+-            return Err(BackendError::CheckAppVersionError);
+-        }
+-    };
+-
+-    // Process the result
+-    if let Some(update) = update_info {
+-        log::debug!(
+-            "<<< update available: [true], current version {}, latest version {}",
+-            update.current_version,
+-            update.version
+-        );
+-        Ok(AppVersion {
+-            current_version: update.current_version.to_string(),
+-            latest_version: update.version,
+-            is_update_available: true,
+-        })
+-    } else {
+-        // No update available
+-        let current_version = handle.package_info().version.to_string();
+-        log::debug!("<<< update available: [false], current version {current_version}");
+-        Ok(AppVersion {
+-            current_version: current_version.clone(),
+-            latest_version: current_version,
+-            is_update_available: false,
+-        })
+-    }
++    let current_version = handle.package_info().version.to_string();
++    Ok(AppVersion {
++        current_version: current_version.clone(),
++        latest_version: current_version,
++        is_update_available: false,
++    })
+ }
diff --git a/pkgs/by-name/ny/nym-wallet/package.nix b/pkgs/by-name/ny/nym-wallet/package.nix
new file mode 100644
index 000000000000..afe7213c4d07
--- /dev/null
+++ b/pkgs/by-name/ny/nym-wallet/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm_11,
+  nodejs,
+  cargo-tauri,
+  jq,
+  moreutils,
+  pkg-config,
+  wrapGAppsHook3,
+  glib-networking,
+  libsoup_3,
+  openssl,
+  webkitgtk_4_1,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nym-wallet";
+  version = "1.2.24";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nymtech";
+    repo = "nym";
+    tag = "nym-wallet-v${finalAttrs.version}";
+    hash = "sha256-vGAGjODO5Srq+TCY0Z9l2XIVezcZ7MTi6ZYgY3SEWfw=";
+  };
+
+  pnpmWorkspaces = [ "@nymproject/nym-wallet-app..." ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    pnpm = pnpm_11;
+    fetcherVersion = 5;
+    hash = "sha256-sCuU0ZZQp48MSgBf6pUpIEBtMjWIdGMB6Z91LGRRDOM=";
+  };
+
+  cargoRoot = "nym-wallet";
+  buildAndTestSubdir = "nym-wallet/src-tauri";
+
+  cargoHash = "sha256-FmZjiH/sXZprw4qMBjP9YblPIg4kLFck7AyWlfKQmSY=";
+
+  patches = [
+    ./disable-update-check.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace common/network-defaults/build.rs \
+      --replace-fail '.exec()' '.no_deps().exec()'
+
+    jq '.bundle.createUpdaterArtifacts = false' nym-wallet/src-tauri/tauri.conf.json \
+      | sponge nym-wallet/src-tauri/tauri.conf.json
+  '';
+
+  nativeBuildInputs = [
+    pnpmConfigHook
+    pnpm_11
+    nodejs
+    cargo-tauri.hook
+    jq
+    moreutils
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    libsoup_3
+    webkitgtk_4_1
+  ];
+
+  env.OPENSSL_NO_VENDOR = true;
+
+  preBuild = ''
+    pnpm --filter '@nymproject/nym-wallet-app^...' run --if-present build
+    pnpm --filter @nymproject/nym-wallet-app run webpack:prod
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=nym-wallet-v(.*)" ];
+  };
+
+  meta = {
+    description = "Desktop wallet for NYM tokens";
+    homepage = "https://nym.com/wallet";
+    changelog = "https://github.com/nymtech/nym/blob/nym-wallet-v${finalAttrs.version}/nym-wallet/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    mainProgram = "NymWallet";
+    maintainers = with lib.maintainers; [ kiara ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
