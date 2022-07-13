From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/aesmd: add qcnl config
Date: Wed, 13 Jul 2022 11:06:08 +0000
Message-ID: <181347.patch.f590bccefa51@nixpkgs.nixlore.dev>
In-Reply-To: <181347@nixpkgs.nixlore.dev>
References: <181347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181347/commits/f590bccefa519cd6821aab7d62e8f889d914fb27
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Roman Volosatovs <rvolosatovs@riseup.net>
---
 nixos/modules/services/security/aesmd.nix | 118 +++++++++++++++++++++-
 nixos/tests/aesmd.nix                     |  20 +++-
 2 files changed, 134 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
index 8b3f010d7c4d..451d7eef98db 100644
--- a/nixos/modules/services/security/aesmd.nix
+++ b/nixos/modules/services/security/aesmd.nix
@@ -6,7 +6,7 @@ let
 
   sgx-psw = pkgs.sgx-psw.override { inherit (cfg) debug; };
 
-  configFile = with cfg.settings; pkgs.writeText "aesmd.conf" (
+  aesmdConfigFile = with cfg.settings; pkgs.writeText "aesmd.conf" (
     concatStringsSep "\n" (
       optional (whitelistUrl != null) "whitelist url = ${whitelistUrl}" ++
       optional (proxy != null) "aesm proxy = ${proxy}" ++
@@ -79,6 +79,110 @@ in
         };
       };
     };
+    qcnl.settings = mkOption {
+      description = lib.mdDoc "QCNL configuration";
+      default = null;
+      type = with types; nullOr (submodule {
+        options.pccsUrl = mkOption {
+          type = with types; nullOr str;
+          default = null;
+          example = "https://localhost:8081/sgx/certification/v3/";
+          description = lib.mdDoc "PCCS server address.";
+        };
+        options.useSecureCert = mkOption {
+          type = with types; nullOr bool;
+          default = null;
+          example = false;
+          description = lib.mdDoc "To accept insecure HTTPS certificate, set this option to `false`.";
+        };
+        options.collateralService = mkOption {
+          type = with types; nullOr str;
+          default = null;
+          example = "https://api.trustedservices.intel.com/sgx/certification/v3/";
+          description = lib.mdDoc ''
+            You can use the Intel PCS or another PCCS to get quote verification collateral.
+
+            Retrieval of PCK Certificates will always use the PCCS described in `config.services.aesmd.qcnl.pccsUrl`.
+
+            When `null`, both PCK Certs and verification collateral will be retrieved using `config.services.aesmd.qcnl.pccsUrl`.
+          '';
+        };
+        options.pccsApiVersion = mkOption {
+          type = with types; nullOr (enum [ "3.0" "3.1" ]);
+          default = null;
+          example = "3.1";
+          description = lib.mdDoc ''
+            If you use a PCCS service to get the quote verification collateral, you can specify which PCCS API version is to be used.
+
+            The legacy 3.0 API will return CRLs in HEX encoded DER format and the sgx_ql_qve_collateral_t.version will be set to 3.0, while
+            the new 3.1 API will return raw DER format and the `sgx_ql_qve_collateral_t.version` will be set to 3.1.
+
+            This setting is ignored if `config.services.aesmd.qcnl.collateralService` is set to the Intel PCS.
+            In this case, the PCCS API version is forced to be 3.1 internally.
+
+            Currently, only values of `"3.0"` and `"3.1"` are valid.
+            Note, if you set this to `"3.1"`, the PCCS used to retrieve verification collateral must support the new 3.1 APIs.
+          '';
+        };
+        options.retryTimes = mkOption {
+          type = with types; nullOr ints.u32;
+          default = null;
+          example = 6;
+          description = lib.mdDoc ''
+            Maximum retry times for QCNL. When `null` or set to `0`, no retry will be performed.
+
+            It will first wait one second and then for all forthcoming retries it will double the waiting time.
+
+            By using {option}`services.aesmd.qcnl.retryDelay` you disable this exponential backoff algorithm.
+          '';
+        };
+        options.retryDelay = mkOption {
+          type = with types; nullOr ints.u32;
+          default = null;
+          example = 10;
+          description = lib.mdDoc ''
+            Sleep this amount of seconds before each retry when a transfer has failed with a transient error.
+          '';
+        };
+        options.localPckUrl = mkOption {
+          type = with types; nullOr str;
+          default = null;
+          example = "http://localhost:8081/sgx/certification/v3/";
+          description = lib.mdDoc ''
+            When not `null`, the QCNL will try to retrieve PCK cert chain from this URL first,
+            and failover to {option}`services.aesmd.qcnl.pccsUrl` as in legacy mode.
+          '';
+        };
+        options.pckCacheExpireHours = mkOption {
+          type = with types; nullOr ints.u32;
+          default = null;
+          example = 168;
+          description = lib.mdDoc ''
+            If {option}`services.aesmd.qcnl.localPckUrl` is `null`, the QCNL will cache PCK certificates in memory by default.
+            The cached PCK certificates will expire after this many hours.
+          '';
+        };
+        options.customRequestOptions = mkOption {
+          type = with types; nullOr attrs;
+          default = null;
+          example = {
+            get_cert = {
+              headers = {
+                head1 = "value1";
+              };
+              params = {
+                param1 = "value1";
+                param2 = "value2";
+              };
+            };
+          };
+          description = lib.mdDoc ''
+            You can add custom request headers and parameters to the get certificate API.
+            But the default PCCS implementation just ignores them.
+          '';
+        };
+      });
+    };
   };
 
   config = mkIf cfg.enable {
@@ -163,8 +267,16 @@ in
           BindReadOnlyPaths = [
             builtins.storeDir
             # Hardcoded path AESM_CONFIG_FILE in psw/ae/aesm_service/source/utils/aesm_config.cpp
-            "${configFile}:/etc/aesmd.conf"
-          ];
+            "${aesmdConfigFile}:/etc/aesmd.conf"
+          ]
+          ++ optional (!isNull cfg.qcnl.settings) (let
+            toSnakeCase = replaceStrings upperChars (map (s: "_${s}") lowerChars);
+            qcnlConfig = builtins.toJSON (mapAttrs' (name: value: nameValuePair (toSnakeCase name) value) (filterAttrs (n: v: !isNull v) cfg.qcnl.settings));
+            qcnlConfigFile = pkgs.writeText "sgx_default_qcnl.conf" qcnlConfig;
+          in
+            # Hardcoded path in qcnl https://github.com/intel/SGXDataCenterAttestationPrimitives/blob/68a77a852cd911a44a97733aec870e9bd93a3b86/QuoteGeneration/qcnl/linux/qcnl_config_impl.cpp#L112
+            "${qcnlConfigFile}:/etc/sgx_default_qcnl.conf"
+          );
           BindPaths = [
             # Hardcoded path CONFIG_SOCKET_PATH in psw/ae/aesm_service/source/core/ipc/SocketConfig.h
             "%t/aesmd:/var/run/aesmd"
diff --git a/nixos/tests/aesmd.nix b/nixos/tests/aesmd.nix
index 848e1c599201..8fb06c19e1e7 100644
--- a/nixos/tests/aesmd.nix
+++ b/nixos/tests/aesmd.nix
@@ -12,6 +12,20 @@
         proxyType = "direct";
         whitelistUrl = "http://nixos.org";
       };
+      qcnl.settings = {
+        pccsUrl = "https://localhost:8081/sgx/certification/v3/";
+        customRequestOptions = {
+          get_cert = {
+            headers = {
+              head1 = "value1";
+            };
+            params = {
+              param1 = "value1";
+              param2 = "value2";
+            };
+          };
+        };
+      };
     };
 
     # Should have access to the AESM socket
@@ -98,5 +112,9 @@
       with subtest("aesmd.service with quote provider library has set AZDCAP_DEBUG_LOG_LEVEL"):
         azdcp_debug_log_level = machine.succeed(f"xargs -0 -L1 -a /proc/{main_pid}/environ | grep AZDCAP_DEBUG_LOG_LEVEL")
         assert azdcp_debug_log_level == "AZDCAP_DEBUG_LOG_LEVEL=INFO\n", "AZDCAP_DEBUG_LOG_LEVEL is not set to INFO"
-    '';
+
+      with subtest("Writes and binds sgx_default_qcnl.conf in service namespace"):
+        qcnl_config = machine.succeed(f"nsenter -m -t {main_pid} ${pkgs.coreutils}/bin/cat /etc/sgx_default_qcnl.conf")
+        assert qcnl_config == '{"custom_request_options":{"get_cert":{"headers":{"head1":"value1"},"params":{"param1":"value1","param2":"value2"}}},"pccs_url":"https://localhost:8081/sgx/certification/v3/"}'
+  '';
 }
