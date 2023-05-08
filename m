From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qsv: init at 0.108.0
Date: Mon, 08 May 2023 13:37:46 +0000
Message-ID: <230684.patch.b20744d064e6@nixpkgs.nixlore.dev>
In-Reply-To: <230684@nixpkgs.nixlore.dev>
References: <230684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230684/commits/b20744d064e6dd0c2109450e5b14fd41150da4e1
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/qsv/default.nix | 86 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/tools/text/qsv/default.nix

diff --git a/pkgs/tools/text/qsv/default.nix b/pkgs/tools/text/qsv/default.nix
new file mode 100644
index 000000000000..efed9f4a604b
--- /dev/null
+++ b/pkgs/tools/text/qsv/default.nix
@@ -0,0 +1,86 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, sqlite
+, zstd
+, stdenv
+, darwin
+, python3
+, file
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "qsv";
+  version = "0.108.0";
+
+  src = fetchFromGitHub {
+    owner = "jqnatividad";
+    repo = "qsv";
+    rev = version;
+    hash = "sha256-pN7DP7B4YdYLuQc1f+/zJXj+SRrLzBTx+4NmydCHugo=";
+  };
+
+  postPatch = ''
+    rm .cargo/config.toml;
+  '';
+
+  cargoHash = "sha256-wT35Qhbm4r/rrsUAUNWmFjLjxiYL1zgIMq2dPNfxFb8=";
+
+  buildInputs =
+    [
+      sqlite
+      zstd
+      file
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.apple_sdk.frameworks.CoreFoundation
+      darwin.apple_sdk.frameworks.IOKit
+      darwin.apple_sdk.frameworks.Security
+    ];
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+    python3
+  ];
+
+  buildNoDefaultFeatures = true;
+
+  buildFeatures = [ "all_features" ];
+
+  checkFlags = [
+    "--skip cmd::validate::test_load_json_via_url"
+    "--skip test_comments::envlist"
+    "--skip test_fetch::fetch_custom_header"
+    "--skip test_fetch::fetch_custom_user_agent"
+    "--skip test_fetch::fetch_jql_multiple"
+    "--skip test_fetch::fetch_jql_multiple_file"
+    "--skip test_fetch::fetch_jql_single"
+    "--skip test_fetch::fetch_jql_single_file"
+    "--skip test_fetch::fetch_ratelimit"
+    "--skip test_fetch::fetch_simple"
+    "--skip test_fetch::fetch_simple_new_col"
+    "--skip test_fetch::fetch_simple_url_template"
+    "--skip test_fetch::fetchpost_custom_user_agent"
+    "--skip test_fetch::fetchpost_literalurl_test"
+    "--skip test_fetch::fetchpost_simple_test"
+    "--skip test_luau::luau_register_lookup_table_ckan"
+    "--skip test_luau::luau_register_lookup_table_on_dathere_url"
+    "--skip test_luau::luau_register_lookup_table_on_url"
+    "--skip test_sniff::sniff_url"
+    "--skip test_sniff::sniff_url_snappy"
+    "--skip test_to::to_parquet_dir"
+    "--skip test_validate::validate_adur_public_toilets_dataset_with_json_schema_url"
+  ];
+
+  env = { ZSTD_SYS_USE_PKG_CONFIG = true; };
+
+  meta = with lib; {
+    description = "CSVs sliced, diced & analyzed";
+    homepage = "https://github.com/jqnatividad/qsv";
+    changelog = "https://github.com/jqnatividad/qsv/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dit7ya ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8b6ffab9979..4e8a083b1058 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11606,6 +11606,8 @@ with pkgs;
 
   qscintilla-qt4 = callPackage ../development/libraries/qscintilla-qt4 { };
 
+  qsv = callPackage ../tools/text/qsv { };
+
   qrcp = callPackage ../tools/networking/qrcp { };
 
   qtikz = libsForQt5.callPackage ../applications/graphics/ktikz { };
