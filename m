From: "hyshka" <bryan@hyshka.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.@vue/language-server: init at 1.8.15
Date: Wed, 04 Oct 2023 18:21:04 +0000
Message-ID: <259042.patch.33b1dbfc03c0@nixpkgs.nixlore.dev>
In-Reply-To: <259042@nixpkgs.nixlore.dev>
References: <259042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259042/commits/33b1dbfc03c022bcdaf272cd0e351e7e2c98fc87
X-GitHub-Login: hyshka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/main-programs.nix           |    1 +
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 1493 ++++++++++-------
 3 files changed, 860 insertions(+), 635 deletions(-)

diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
index bd7229556908..356c7efcf914 100644
--- a/pkgs/development/node-packages/main-programs.nix
+++ b/pkgs/development/node-packages/main-programs.nix
@@ -18,6 +18,7 @@
   "@tailwindcss/language-server" = "tailwindcss-language-server";
   "@uppy/companion" = "companion";
   "@vue/cli" = "vue";
+  "@vue/language-server" = "vue-language-server";
   "@webassemblyjs/repl-1.11.1" = "wasm";
   "@webassemblyjs/wasm-strip" = "wasm-strip";
   "@webassemblyjs/wasm-text-gen-1.11.1" = "wasmgen";
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 74f38684a99b..71b348687310 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -15,6 +15,7 @@
 , "@uppy/companion"
 , "@volar/vue-language-server"
 , "@vue/cli"
+, "@vue/language-server"
 , {"@webassemblyjs/cli": "1.11.1"}
 , {"@webassemblyjs/repl": "1.11.1"}
 , "@webassemblyjs/wasm-strip"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index ce2a41d5a607..04d66b0910ab 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -3019,40 +3019,40 @@ let
         sha512 = "htzFO1Zc57S8kgdRK9mLcPVTW1BY2ijfH7Dk2CeZmspTWKdKqSo1iwmqrq2WtRjFlo8aRZYgLX0wFrDXF/9DLA==";
       };
     };
-    "@cdktf/cli-core-0.18.0" = {
+    "@cdktf/cli-core-0.18.1" = {
       name = "_at_cdktf_slash_cli-core";
       packageName = "@cdktf/cli-core";
-      version = "0.18.0";
+      version = "0.18.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@cdktf/cli-core/-/cli-core-0.18.0.tgz";
-        sha512 = "LmT9XZ5T3ywlcLGTknNXqXfE2x7lJqTSdS4FuYdtv+Axrc8FxkIMmEQhefr10plto+P8vxdSGw5yHwMdnDv8tA==";
+        url = "https://registry.npmjs.org/@cdktf/cli-core/-/cli-core-0.18.1.tgz";
+        sha512 = "VDJCakC3UWML0ggygvw2zZogFBF8q3wCR7UHeBwOVHGcd5d3I9Oyox12YQx2nRW+CDwzki3zy3yToyiEUOSdMw==";
       };
     };
-    "@cdktf/commons-0.18.0" = {
+    "@cdktf/commons-0.18.1" = {
       name = "_at_cdktf_slash_commons";
       packageName = "@cdktf/commons";
-      version = "0.18.0";
+      version = "0.18.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@cdktf/commons/-/commons-0.18.0.tgz";
-        sha512 = "Ndw+yiAQV0K2gOtpyOHrtlw3GByvrBJKb78qraKD5GmGn9Dw40NAtnnQH+E31U7Hi1iwtSoHY/S3qCK1OozH8w==";
+        url = "https://registry.npmjs.org/@cdktf/commons/-/commons-0.18.1.tgz";
+        sha512 = "1DdQyimydP+Ex+n/o91Q+IA0TlHJ4b5AjNm2tZO0LBB1Tksn6up5eqA6DnxP2DcZR5j9fjZeaKbRO9FOWrr9jQ==";
       };
     };
-    "@cdktf/hcl2cdk-0.18.0" = {
+    "@cdktf/hcl2cdk-0.18.1" = {
       name = "_at_cdktf_slash_hcl2cdk";
       packageName = "@cdktf/hcl2cdk";
-      version = "0.18.0";
+      version = "0.18.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@cdktf/hcl2cdk/-/hcl2cdk-0.18.0.tgz";
-        sha512 = "yL2Og55Ga0QT8yR8t6Dbp2CqzAj3TGspMbptcS468BSFq3OxWtOn4d7EzqvNnKBIVJn1fFUSzv8ooZ4feUhH5w==";
+        url = "https://registry.npmjs.org/@cdktf/hcl2cdk/-/hcl2cdk-0.18.1.tgz";
+        sha512 = "fG3NR2Fv3dRoTgZWSiaHML72+ikZPG/BSklxncr86t4WJfLAoYc5M88JX4B0ocCrYZtqADyE3ATLXFFOD4N3Cw==";
       };
     };
-    "@cdktf/hcl2json-0.18.0" = {
+    "@cdktf/hcl2json-0.18.1" = {
       name = "_at_cdktf_slash_hcl2json";
       packageName = "@cdktf/hcl2json";
-      version = "0.18.0";
+      version = "0.18.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@cdktf/hcl2json/-/hcl2json-0.18.0.tgz";
-        sha512 = "wnnGTdXExmG+HCLsAsce3fOTDBpj8MpadMzKU7hxj+/xdGvACnU0JB7wcK0FRIKlbJFmxgwYzFmVrgd7z3Be/g==";
+        url = "https://registry.npmjs.org/@cdktf/hcl2json/-/hcl2json-0.18.1.tgz";
+        sha512 = "zsWgeMxzhJEthkl4SA6VHEd6A3Nx9Jq6mYNFDvB0RtRUFoLVNJuuzgvwyUoeuzgMuOGtU3DhyvfYS8THDJKzuQ==";
       };
     };
     "@cdktf/node-pty-prebuilt-multiarch-0.10.1-pre.10" = {
@@ -3064,13 +3064,22 @@ let
         sha512 = "5ysQrHJvqYLYg407KvaDNu+xx68ZGaqeF0SohXe5e4yNqJhPFPUQ536rkReQcPc2yZiF5PDmmvf5T9MOacHpSQ==";
       };
     };
-    "@cdktf/provider-generator-0.18.0" = {
+    "@cdktf/provider-generator-0.18.1" = {
       name = "_at_cdktf_slash_provider-generator";
       packageName = "@cdktf/provider-generator";
-      version = "0.18.0";
+      version = "0.18.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@cdktf/provider-generator/-/provider-generator-0.18.0.tgz";
-        sha512 = "w3MqL9OY41HlC6hAtVQ9AQQFZRekzRhOEXmw7VLBQBf0HHvdNB/sgeyvK1Pbs/SpkzgKWTMP7RWbu0sFtC7KTQ==";
+        url = "https://registry.npmjs.org/@cdktf/provider-generator/-/provider-generator-0.18.1.tgz";
+        sha512 = "BnAhXJIAgo6QgEV2xr098yI4sKzWILDe8lOciamlazt7t76ffHSsyhSOXkPwLvro6Hk0GiXQvTkyV2ELF7bW6g==";
+      };
+    };
+    "@cdktf/provider-schema-0.18.1" = {
+      name = "_at_cdktf_slash_provider-schema";
+      packageName = "@cdktf/provider-schema";
+      version = "0.18.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@cdktf/provider-schema/-/provider-schema-0.18.1.tgz";
+        sha512 = "t8aUKi28iz3SPAtsDqB8/02FpmHtF3/Yy0M9Adxe3mJK+R4A3nG5DHBvUAan4BFZFp01NHyC9dvrll6zMhe2HA==";
       };
     };
     "@chemzqm/msgpack-lite-0.1.29" = {
@@ -5539,31 +5548,31 @@ let
         sha512 = "k2Ty1JcVojjJFwrg/ThKi2ujJ7XNLYaFGNB/bWT9wGR+oSMJHMa5w+CUq6p/pVrKeNNgA7pCqEcjSnHVoqJQFw==";
       };
     };
-    "@gitbeaker/core-39.16.0" = {
+    "@gitbeaker/core-39.17.0" = {
       name = "_at_gitbeaker_slash_core";
       packageName = "@gitbeaker/core";
-      version = "39.16.0";
+      version = "39.17.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@gitbeaker/core/-/core-39.16.0.tgz";
-        sha512 = "O0CiVt7EwD7zOqMBluEI+PsJL0bIotxcmvQLTh0vd7ylpK0J3QVPpe1/63hI1njaJDpwBR1jfErXD1xxkjQ5zA==";
+        url = "https://registry.npmjs.org/@gitbeaker/core/-/core-39.17.0.tgz";
+        sha512 = "yKlI2qpi6k+aQsfNwlRjmeiKyDcB2xf3NHp5XzMpHdiXUMjwFmNrlmEv8TLj5mdrwDgZWGpUHVHX9xKwHri8eA==";
       };
     };
-    "@gitbeaker/requester-utils-39.16.0" = {
+    "@gitbeaker/requester-utils-39.17.0" = {
       name = "_at_gitbeaker_slash_requester-utils";
       packageName = "@gitbeaker/requester-utils";
-      version = "39.16.0";
+      version = "39.17.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@gitbeaker/requester-utils/-/requester-utils-39.16.0.tgz";
-        sha512 = "SEBGY4yyuuAPU7Bk/oWxHNM/bUhCMToW6r8G0PItM7BfYbF344MpRUYmcKvbFNBycctpU0qoyabWYi5SH3cVaw==";
+        url = "https://registry.npmjs.org/@gitbeaker/requester-utils/-/requester-utils-39.17.0.tgz";
+        sha512 = "ymy3xA9HZTdZ7GJMR7ewdGQa4JoLAmIdN6T8F5FEvLB4AYBwVqwIyitX4mrnukqI4FlGF/Lt5IUIp4zUDmJXQQ==";
       };
     };
-    "@gitbeaker/rest-39.16.0" = {
+    "@gitbeaker/rest-39.17.0" = {
       name = "_at_gitbeaker_slash_rest";
       packageName = "@gitbeaker/rest";
-      version = "39.16.0";
+      version = "39.17.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@gitbeaker/rest/-/rest-39.16.0.tgz";
-        sha512 = "J7JRYO4AuZaeNA75dHeH48ZuOp9111kWUYOlAmwl2VfhTwkjdjjDSKV8/bn7vs/3qLJlyxI1NxoHpOpTyyWEyw==";
+        url = "https://registry.npmjs.org/@gitbeaker/rest/-/rest-39.17.0.tgz";
+        sha512 = "P5mg66aKJrMfZag3DXJlqnrFjtRjg6gQgrT3AotN0A7TDQyxXNAOtE19k+etXkXzecaNA01HYNp9aIxXpa5y9A==";
       };
     };
     "@grammarly/sdk-1.11.0" = {
@@ -6088,22 +6097,22 @@ let
         sha512 = "LBWf21EYmOJnM4azYPM4LsNbiH9GBK8rc1dwmDhuUELI43dEOGWSs2ateLn8/E9vyrVELGwQ1Y3Bu61YHa8kaA==";
       };
     };
-    "@inquirer/checkbox-1.3.12" = {
+    "@inquirer/checkbox-1.4.0" = {
       name = "_at_inquirer_slash_checkbox";
       packageName = "@inquirer/checkbox";
-      version = "1.3.12";
+      version = "1.4.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@inquirer/checkbox/-/checkbox-1.3.12.tgz";
-        sha512 = "Jz2XAwN6R9ONtb7+QqmUhKtVL7lumunHhUoNuOzBj2mP/pe/sNZzJQKGbwiePPyKot64vzDAJ4qiBES0ubpb+A==";
+        url = "https://registry.npmjs.org/@inquirer/checkbox/-/checkbox-1.4.0.tgz";
+        sha512 = "7YcekwCvMTjrgjUursrH6AGZUSPw7gKPMvp0VhM3iq9mL46a7AeCfOTQTW0UPeiIfWmZK8wHyAD6wIhfDyLHpw==";
       };
     };
-    "@inquirer/confirm-2.0.13" = {
+    "@inquirer/confirm-2.0.14" = {
       name = "_at_inquirer_slash_confirm";
       packageName = "@inquirer/confirm";
-      version = "2.0.13";
+      version = "2.0.14";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@inquirer/confirm/-/confirm-2.0.13.tgz";
-        sha512 = "MoobMgUxq0UCEcNm8O2zegEoSbf9DdYQfmW2csTcpIbLfrv3LfPTWoFcgY50cS8CXpP2o/Dog2GH03jWxzNIzg==";
+        url = "https://registry.npmjs.org/@inquirer/confirm/-/confirm-2.0.14.tgz";
+        sha512 = "Elzo5VX5lO1q9xy8CChDtDQNVLaucufdZBAM12qdfX1L3NQ+TypnZytGmWDXHBTpBTwuhEuwxNvUw7B0HCURkw==";
       };
     };
     "@inquirer/core-2.3.1" = {
@@ -6115,49 +6124,49 @@ let
         sha512 = "faYAYnIfdEuns3jGKykaog5oUqFiEVbCx9nXGZfUhyEEpKcHt5bpJfZTb3eOBQKo8I/v4sJkZeBHmFlSZQuBCw==";
       };
     };
-    "@inquirer/core-5.0.1" = {
+    "@inquirer/core-5.1.0" = {
       name = "_at_inquirer_slash_core";
       packageName = "@inquirer/core";
-      version = "5.0.1";
+      version = "5.1.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@inquirer/core/-/core-5.0.1.tgz";
-        sha512 = "mRf9YFdrSa3+nHA8n/SUF/sDJcK6C5KlXS5xYwIB2NWfESYYBM2KTpubJPBR0sJxsrsZZC2WgfYl8TURPvMm8g==";
+        url = "https://registry.npmjs.org/@inquirer/core/-/core-5.1.0.tgz";
+        sha512 = "EVnific72BhMOMo8mElvrYhGFWJZ73X6j0I+fITIPTsdAz6Z9A3w3csKy+XaH87/5QAEIQHR7RSCVXvQpIqNdQ==";
       };
     };
-    "@inquirer/editor-1.2.11" = {
+    "@inquirer/editor-1.2.12" = {
       name = "_at_inquirer_slash_editor";
       packageName = "@inquirer/editor";
-      version = "1.2.11";
+      version = "1.2.12";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@inquirer/editor/-/editor-1.2.11.tgz";
-        sha512 = "5WcjiTZsr8utlmfOFcHIC0o2Mdg3nXUf1ij5IZtgJTFd8QOy7N/sfsZHW0p1wY+YSbX6Sxd+YyUCJ2t6xQiyqA==";
+        url = "https://registry.npmjs.org/@inquirer/editor/-/editor-1.2.12.tgz";
+        sha512 = "Y7zXQqcglPbbPkx0DPwx6HQFstJR5uex4hoQprjpdxSj8+Bf04+Og6mK/FNxoQbPvoNecegtmMGxDC+hVcMJZA==";
       };
     };
-    "@inquirer/expand-1.1.12" = {
+    "@inquirer/expand-1.1.13" = {
       name = "_at_inquirer_slash_expand";
       packageName = "@inquirer/expand";
-      version = "1.1.12";
+      version = "1.1.13";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@inquirer/expand/-/expand-1.1.12.tgz";
-        sha512 = "xNDrp5TO3xclcSqlWClskQd11OyGjnW2lek/4xeWQUrNKO1nN9VAzRAaEAkSpxF5FXG38M9oIBq6SMCYtBx/zw==";
+        url = "https://registry.npmjs.org/@inquirer/expand/-/expand-1.1.13.tgz";
+        sha512 = "/+7CGCa7iyJIpli0NtukEAjSI7+wGgjYzsByLVSSAk3U696ZlCCP6iPtsWx6d1qfmaMmCzejcjylOj6OAeu4bA==";
       };
     };
-    "@inquirer/input-1.2.12" = {
+    "@inquirer/input-1.2.13" = {
       name = "_at_inquirer_slash_input";
       packageName = "@inquirer/input";
-      version = "1.2.12";
+      version = "1.2.13";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@inquirer/input/-/input-1.2.12.tgz";
-        sha512 = "ruckbVn/Jv+Pkqod7ACKNOtiKkW/DKSmWn11TUsJweuUbQQMWX5V/9nUvbX/4mJV9bFX817rnJhRru3MwjU8jA==";
+        url = "https://registry.npmjs.org/@inquirer/input/-/input-1.2.13.tgz";
+        sha512 = "gALuvSpZRYfqygPjlYWodMZ4TXwALvw7Pk4tRFhE1oMN79rLVlg88Z/X6JCUh+uV2qLaxxgbeP+cgPWTvuWsCg==";
       };
     };
-    "@inquirer/password-1.1.12" = {
+    "@inquirer/password-1.1.13" = {
       name = "_at_inquirer_slash_password";
       packageName = "@inquirer/password";
-      version = "1.1.12";
+      version = "1.1.13";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@inquirer/password/-/password-1.1.12.tgz";
-        sha512 = "vVNxEVbe+XltKZlLBFvo4IcKwGyqmnc5cQkoEOTDYs0Jazrxct3x8bu89FpRhT/e93gm/TnWpqdI47+B7n/sWw==";
+        url = "https://registry.npmjs.org/@inquirer/password/-/password-1.1.13.tgz";
+        sha512 = "6STGbL4Vm6ohE2yDBOSENCpCeywnvPux5psZVpvblGDop1oPiZkdsVI+NhsA0c4BE6YT0fNVK8Oqxf5Dgt5k7g==";
       };
     };
     "@inquirer/prompts-2.3.1" = {
@@ -6169,22 +6178,22 @@ let
         sha512 = "YQeBFzIE+6fcec5N/U2mSz+IcKEG4wtGDwF7MBLIDgITWzB3o723JpKJ1rxWqdCvTXkYE+gDXK/seSN6omo3DQ==";
       };
     };
-    "@inquirer/rawlist-1.2.12" = {
+    "@inquirer/rawlist-1.2.13" = {
       name = "_at_inquirer_slash_rawlist";
       packageName = "@inquirer/rawlist";
-      version = "1.2.12";
+      version = "1.2.13";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@inquirer/rawlist/-/rawlist-1.2.12.tgz";
-        sha512 = "j5n4TpK4YP/Wt+hREjzDsqALulOocAEl1e4l8Mt2+2DQ66hWrfBTazkEaQJSeaTLRbm9153NjuObRD1+mQqg7g==";
+        url = "https://registry.npmjs.org/@inquirer/rawlist/-/rawlist-1.2.13.tgz";
+        sha512 = "f+bASrCY2x2F90MrBYX7nUSetL6FsVLfskhGWEyVwj6VIXzc9T878z3v7KU3V10D1trWrCVHOdeqEcbnO68yhg==";
       };
     };
-    "@inquirer/select-1.2.12" = {
+    "@inquirer/select-1.3.0" = {
       name = "_at_inquirer_slash_select";
       packageName = "@inquirer/select";
-      version = "1.2.12";
+      version = "1.3.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@inquirer/select/-/select-1.2.12.tgz";
-        sha512 = "+KeKbxjJ/qa1yUxwaD38fhhi1nzL2qGigdT/E/GwXLtoWLJ8Rl8hCe37xRB2gP8yK3vhhv6ll8C4bgJtu2hIWA==";
+        url = "https://registry.npmjs.org/@inquirer/select/-/select-1.3.0.tgz";
+        sha512 = "3sL5odCDYI+i+piAFqFa5ULDUKEpc0U1zEY4Wm6gjP6nMAHWM8r1UzMlpQXCyHny91Tz+oeSLeKinAde0z6R7w==";
       };
     };
     "@inquirer/type-1.1.5" = {
@@ -6808,13 +6817,13 @@ let
         sha512 = "XPIN3cYDXsoJI/oDWoR2tD++juVrhgIago9xyKhZ7IhGlzdDM9QgC8D8saKNCz5pindGcznFr2HBSsEQSWnSjw==";
       };
     };
-    "@lezer/lr-1.3.12" = {
+    "@lezer/lr-1.3.13" = {
       name = "_at_lezer_slash_lr";
       packageName = "@lezer/lr";
-      version = "1.3.12";
+      version = "1.3.13";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lezer/lr/-/lr-1.3.12.tgz";
-        sha512 = "5nwY1JzCueUdRtlMBnlf1SUi69iGCq2ABq7WQFQMkn/kxPvoACAEnTp4P17CtXxYr7WCwtYPLL2AEvxKPuF1OQ==";
+        url = "https://registry.npmjs.org/@lezer/lr/-/lr-1.3.13.tgz";
+        sha512 = "RLAbau/4uSzKgIKj96mI5WUtG1qtiR0Frn0Ei9zhPj8YOkHM+1Bb8SgdVvmR/aWJCFIzjo2KFnDiRZ75Xf5NdQ==";
       };
     };
     "@ljharb/through-2.3.9" = {
@@ -6979,13 +6988,13 @@ let
         sha512 = "W6CLUJ2eBMw3Rec70qrsEW0jOm/3twwJv21mrmj2yORiaVmVYGS4sSS5yUwvQc1ZlDLYGPnClVWmUUMagKNsfA==";
       };
     };
-    "@microsoft/rush-lib-5.107.4" = {
+    "@microsoft/rush-lib-5.108.0" = {
       name = "_at_microsoft_slash_rush-lib";
       packageName = "@microsoft/rush-lib";
-      version = "5.107.4";
+      version = "5.108.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@microsoft/rush-lib/-/rush-lib-5.107.4.tgz";
-        sha512 = "B9s0HhvXbQXHE14q2TcI9FMHYB0WvmlXTdXhsmumJ3tddJQd9jVxIdQd5H5OBGELULLc1UQnnTFAid4/cND6UA==";
+        url = "https://registry.npmjs.org/@microsoft/rush-lib/-/rush-lib-5.108.0.tgz";
+        sha512 = "UO/b8csUtXWVE/9MI/SnxqEZ1cO7WfCXkTfKUUHW4wYtyysjF5s9k4szqIKiTK3h8MzutQ0EcDSRzxWhsM9log==";
       };
     };
     "@mischnic/json-sourcemap-0.1.1" = {
@@ -7168,15 +7177,6 @@ let
         sha512 = "oGB+UxlgWcgQkgwo8GcEGwemoTFt3FIO9ababBmaGwXIoBKZ+GTy0pP185beGg7Llih/NSHSV2XAs1lnznocSg==";
       };
     };
-    "@npmcli/ci-detect-1.4.0" = {
-      name = "_at_npmcli_slash_ci-detect";
-      packageName = "@npmcli/ci-detect";
-      version = "1.4.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@npmcli/ci-detect/-/ci-detect-1.4.0.tgz";
-        sha512 = "3BGrt6FLjqM6br5AhWRKTr3u5GIVkjRYeAFrMp3HjnfICrg4xOrVRwFavKT6tsp++bq5dluL5t8ME/Nha/6c1Q==";
-      };
-    };
     "@npmcli/config-6.3.0" = {
       name = "_at_npmcli_slash_config";
       packageName = "@npmcli/config";
@@ -7474,13 +7474,13 @@ let
         sha512 = "u+GXX/KAGL9S10LxAwNUaWdzbEBARJ92ogmM7g3gDVud2HioCmvWQCDohNRVZ9GYV9oKwZ/M8xwd6a1d95rEKQ==";
       };
     };
-    "@oclif/plugin-not-found-2.4.2" = {
+    "@oclif/plugin-not-found-2.4.3" = {
       name = "_at_oclif_slash_plugin-not-found";
       packageName = "@oclif/plugin-not-found";
-      version = "2.4.2";
+      version = "2.4.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@oclif/plugin-not-found/-/plugin-not-found-2.4.2.tgz";
-        sha512 = "NT/MRj5haUhkJJGf7wiF9+PslMfceQzkn8YkmdWON/X0iMPeoEst3aa50eSZvw79id+Kckl9kneJndqrUgWu/w==";
+        url = "https://registry.npmjs.org/@oclif/plugin-not-found/-/plugin-not-found-2.4.3.tgz";
+        sha512 = "nIyaR4y692frwh7wIHZ3fb+2L6XEecQwRDIb4zbEam0TvaVmBQWZoColQyWA84ljFBPZ8XWiQyTz+ixSwdRkqg==";
       };
     };
     "@oclif/plugin-plugins-2.4.7" = {
@@ -8734,13 +8734,13 @@ let
         sha512 = "OLkDZSqkA1mkoPNPvLFXyI6fb0enCuFji6Zfditi/CLAo9kmIhQFmEUDu4krSB8i908EljG8YwL5Xjxzm5wsWA==";
       };
     };
-    "@prisma/engines-5.3.1" = {
+    "@prisma/engines-5.4.0" = {
       name = "_at_prisma_slash_engines";
       packageName = "@prisma/engines";
-      version = "5.3.1";
+      version = "5.4.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@prisma/engines/-/engines-5.3.1.tgz";
-        sha512 = "6QkILNyfeeN67BNEPEtkgh3Xo2tm6D7V+UhrkBbRHqKw9CTaz/vvTP/ROwYSP/3JT2MtIutZm/EnhxUiuOPVDA==";
+        url = "https://registry.npmjs.org/@prisma/engines/-/engines-5.4.0.tgz";
+        sha512 = "tnPa5Z1D70iPahvy9xG0bH5GD6Pb25Q+rH76+N1JKwQFe6vA3LyKyVzQrG4CQCI6N5PCJHJxlahJeCgcTJfLsg==";
       };
     };
     "@prisma/prisma-schema-wasm-5.3.1-2.61e140623197a131c2a6189271ffee05a7aa9a59" = {
@@ -8842,13 +8842,13 @@ let
         sha512 = "Vvn3zZrhQZkkBE8LSuW3em98c0FwgO4nxzv6OdSxPKJIEKY2bGbHn+mhGIPerzI4twdxaP8/0+06HBpwf345Lw==";
       };
     };
-    "@putdotio/api-client-8.37.0" = {
+    "@putdotio/api-client-8.38.0" = {
       name = "_at_putdotio_slash_api-client";
       packageName = "@putdotio/api-client";
-      version = "8.37.0";
+      version = "8.38.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@putdotio/api-client/-/api-client-8.37.0.tgz";
-        sha512 = "eHYxjkRWy6uUOvfyP3t5hArTnepUNr60S/D+hwpC8pudrJ8C4xvzI9hNwE6ngX5shGl2YMtCQctW9Op+uKkRog==";
+        url = "https://registry.npmjs.org/@putdotio/api-client/-/api-client-8.38.0.tgz";
+        sha512 = "Uqb1t8hLGaoPSEtGnRdQCJMYqnPnrcI31pmO5FWTP4+5pKP6CTarg47J3WqT+XIbqhXrh08X0LMt/jsBg5l8QA==";
       };
     };
     "@react-native/normalize-color-2.1.0" = {
@@ -9076,40 +9076,40 @@ let
         sha512 = "iKnFXr7NkdZAIHiIWE+BX5ULi/ucVFYWD6TbAV+rZctiRTY2PL6tsIKhoIOaoskiWAkgu+VsbXgUVDNLHf+InQ==";
       };
     };
-    "@rushstack/heft-config-file-0.14.1" = {
+    "@rushstack/heft-config-file-0.14.2" = {
       name = "_at_rushstack_slash_heft-config-file";
       packageName = "@rushstack/heft-config-file";
-      version = "0.14.1";
+      version = "0.14.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@rushstack/heft-config-file/-/heft-config-file-0.14.1.tgz";
-        sha512 = "PO4NvZX/HtasfRh6Izt/kGxZ0RxFF5CEu+0KER2/0y4KBPsSpuLhNOIwiQpAkYqWjCs95DEl8FZDSRCSRpZwiw==";
+        url = "https://registry.npmjs.org/@rushstack/heft-config-file/-/heft-config-file-0.14.2.tgz";
+        sha512 = "X29DqXN6dyvkZm4hIewFkCCub1lxY8LPsyWSYqkuZ1E5f70ibKBp8P+nf2QzjQ7XcJzqDuq5fWrvPzi5N6M5lg==";
       };
     };
-    "@rushstack/node-core-library-3.60.1" = {
+    "@rushstack/node-core-library-3.61.0" = {
       name = "_at_rushstack_slash_node-core-library";
       packageName = "@rushstack/node-core-library";
-      version = "3.60.1";
+      version = "3.61.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@rushstack/node-core-library/-/node-core-library-3.60.1.tgz";
-        sha512 = "cWKCImfezPvILKu5eUPkz0Mp/cO/zOSJdPD64KHliBcdmbPHg/sF4rEL7WJkWywXT1RQ/U/N8uKdXMe7jDCXNw==";
+        url = "https://registry.npmjs.org/@rushstack/node-core-library/-/node-core-library-3.61.0.tgz";
+        sha512 = "tdOjdErme+/YOu4gPed3sFS72GhtWCgNV9oDsHDnoLY5oDfwjKUc9Z+JOZZ37uAxcm/OCahDHfuu2ugqrfWAVQ==";
       };
     };
-    "@rushstack/package-deps-hash-4.1.5" = {
+    "@rushstack/package-deps-hash-4.1.9" = {
       name = "_at_rushstack_slash_package-deps-hash";
       packageName = "@rushstack/package-deps-hash";
-      version = "4.1.5";
+      version = "4.1.9";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@rushstack/package-deps-hash/-/package-deps-hash-4.1.5.tgz";
-        sha512 = "FKNaypRvnX1DZVcAmZsjk9DgiZkK8E8jiWF1On8XUANBaNUMmVi11lSbnbQSpeOm5Eym6aiQTVm/Kic/xyqNFw==";
+        url = "https://registry.npmjs.org/@rushstack/package-deps-hash/-/package-deps-hash-4.1.9.tgz";
+        sha512 = "KOG+zOlPf3waRz9ANT2GQ5pbZTYt32JrdYGHuP1u/arFMroGSAtTKHREEFy00/VL+tFv8/R4vmO8Qsuy4P0n4w==";
       };
     };
-    "@rushstack/package-extractor-0.6.6" = {
+    "@rushstack/package-extractor-0.6.10" = {
       name = "_at_rushstack_slash_package-extractor";
       packageName = "@rushstack/package-extractor";
-      version = "0.6.6";
+      version = "0.6.10";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@rushstack/package-extractor/-/package-extractor-0.6.6.tgz";
-        sha512 = "qzZ/MXQ9SGWooFfSECEst6HbX34li3spgl//0Srx2YEghcSYAeJo26x5Ani+86GWXFpw3WifnZnXQ4k6sfJr5w==";
+        url = "https://registry.npmjs.org/@rushstack/package-extractor/-/package-extractor-0.6.10.tgz";
+        sha512 = "oF+GKXAu4AQ+g2aBdP72k2z/U8TBNGUQVWF8zLuV8YSrvPN9p74I7FMg8bsnQDmT3RNt4UzEM8fbPcIUpHXDdg==";
       };
     };
     "@rushstack/rig-package-0.5.1" = {
@@ -9121,58 +9121,58 @@ let
         sha512 = "pXRYSe29TjRw7rqxD4WS3HN/sRSbfr+tJs4a9uuaSIBAITbUggygdhuG0VrO0EO+QqH91GhYMN4S6KRtOEmGVA==";
       };
     };
-    "@rushstack/rush-amazon-s3-build-cache-plugin-5.107.4" = {
+    "@rushstack/rush-amazon-s3-build-cache-plugin-5.108.0" = {
       name = "_at_rushstack_slash_rush-amazon-s3-build-cache-plugin";
       packageName = "@rushstack/rush-amazon-s3-build-cache-plugin";
-      version = "5.107.4";
+      version = "5.108.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@rushstack/rush-amazon-s3-build-cache-plugin/-/rush-amazon-s3-build-cache-plugin-5.107.4.tgz";
-        sha512 = "H0/1kK1SPCzBpIgKZ5ZZp904jPoTD/oe+Oac1sXyIUf436/oTFzsode2CJJClAD3NzjKAX/+PHBsWrfaYkDJmg==";
+        url = "https://registry.npmjs.org/@rushstack/rush-amazon-s3-build-cache-plugin/-/rush-amazon-s3-build-cache-plugin-5.108.0.tgz";
+        sha512 = "XNaNx7yhFwObKm/OBBA3NdtaMcZAIPf+eZskKz2QsYrb+C/zNFc2v0KyuSDZ6OOqor7CIUbBX4zyJbJazXjSSg==";
       };
     };
-    "@rushstack/rush-azure-storage-build-cache-plugin-5.107.4" = {
+    "@rushstack/rush-azure-storage-build-cache-plugin-5.108.0" = {
       name = "_at_rushstack_slash_rush-azure-storage-build-cache-plugin";
       packageName = "@rushstack/rush-azure-storage-build-cache-plugin";
-      version = "5.107.4";
+      version = "5.108.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@rushstack/rush-azure-storage-build-cache-plugin/-/rush-azure-storage-build-cache-plugin-5.107.4.tgz";
-        sha512 = "OQTaGxyrnGrC4/yCjkB4Pb/qPefTACmeZqJnOZ1oFPkeuc4o4bB7D0d4mCrKeFL3P47qfhEkuEYDEErQ8Wm9qg==";
+        url = "https://registry.npmjs.org/@rushstack/rush-azure-storage-build-cache-plugin/-/rush-azure-storage-build-cache-plugin-5.108.0.tgz";
+        sha512 = "AWMy86ErfS6oZc+QivDfroaVysVsnQZxnXNV/xoswArPsiPeFimHBXx/aV2YCa6xMSxNzEK3iB+34lW7gGSDUg==";
       };
     };
-    "@rushstack/rush-http-build-cache-plugin-5.107.4" = {
+    "@rushstack/rush-http-build-cache-plugin-5.108.0" = {
       name = "_at_rushstack_slash_rush-http-build-cache-plugin";
       packageName = "@rushstack/rush-http-build-cache-plugin";
-      version = "5.107.4";
+      version = "5.108.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@rushstack/rush-http-build-cache-plugin/-/rush-http-build-cache-plugin-5.107.4.tgz";
-        sha512 = "fJrE9g5LBobvDLCWqwk9UjkAdEdPE81HCO80kE8DfmCTLqSqEFbonCB49ReIGOsdRg9JxIULYSNc1Owa9yy8UQ==";
+        url = "https://registry.npmjs.org/@rushstack/rush-http-build-cache-plugin/-/rush-http-build-cache-plugin-5.108.0.tgz";
+        sha512 = "u0BYO2nQy9sYD+85zgn1/PBY8SLHTXTuqn/0LYkmiAfOYVoq1Pp2nngjA+q79VC05vd2QrKn2AAdqjEAf98FDQ==";
       };
     };
-    "@rushstack/rush-sdk-5.107.4" = {
+    "@rushstack/rush-sdk-5.108.0" = {
       name = "_at_rushstack_slash_rush-sdk";
       packageName = "@rushstack/rush-sdk";
-      version = "5.107.4";
+      version = "5.108.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@rushstack/rush-sdk/-/rush-sdk-5.107.4.tgz";
-        sha512 = "SJyr6ZQqLTc58sxnI50WzDRegIv+KkgKpixjrUz/rOJJfeiw5aBO+DU/tSGDOnuAdJUWYZFUGiLCLmMOrJmDOQ==";
+        url = "https://registry.npmjs.org/@rushstack/rush-sdk/-/rush-sdk-5.108.0.tgz";
+        sha512 = "Xk4gOlDhwnbcrpd27Mghe3pcyCyjoMa4ffPdUzKws3dHz5c/5y/elhXz/CJ6BTPeDStojf3uAynZ6HVR2CjrEA==";
       };
     };
-    "@rushstack/stream-collator-4.1.6" = {
+    "@rushstack/stream-collator-4.1.10" = {
       name = "_at_rushstack_slash_stream-collator";
       packageName = "@rushstack/stream-collator";
-      version = "4.1.6";
+      version = "4.1.10";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@rushstack/stream-collator/-/stream-collator-4.1.6.tgz";
-        sha512 = "rJbQmEsEEPE4guuQuppaSF3XayDya5lSexFE4GK35rMo51CWvKYP94e0RZ13bd0GgipaAy3x2ASMtifbr8ShnA==";
+        url = "https://registry.npmjs.org/@rushstack/stream-collator/-/stream-collator-4.1.10.tgz";
+        sha512 = "b7AXOBoUKgCCdWvooImm9tPDHYvCqvrymuslppzIdqZ5Tbj1c+Tfr0KYD47sdciEAiNo9GpwmdUR7tGJ5n4UVQ==";
       };
     };
-    "@rushstack/terminal-0.7.5" = {
+    "@rushstack/terminal-0.7.9" = {
       name = "_at_rushstack_slash_terminal";
       packageName = "@rushstack/terminal";
-      version = "0.7.5";
+      version = "0.7.9";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@rushstack/terminal/-/terminal-0.7.5.tgz";
-        sha512 = "eDrGrhlOi2IOR5bjJ5ILjNz2Q4B8VpCtUnVPBrLZEhjDqlHzblzEt/AeKRo1aIk0n2NsbgdQH9pi8+0TJLDLrA==";
+        url = "https://registry.npmjs.org/@rushstack/terminal/-/terminal-0.7.9.tgz";
+        sha512 = "ypDvpgAklc4m1ONamk1WpERmMyPJUkxSOG7YJyolMUz9gbsMxaEEhc4l7Qc1ZIZZTh2HfhX+yb0dETSJG/r+bg==";
       };
     };
     "@rushstack/ts-command-line-4.16.1" = {
@@ -9265,6 +9265,15 @@ let
         sha512 = "P33hHGdldxGabLFjPPpaTxVolMrzrcegejx+0GxjrIb9Zv48D8yAIA/QTDR2dFl7Uz7urX8aX6+5bCZslr+gWQ==";
       };
     };
+    "@sentry-internal/tracing-7.73.0" = {
+      name = "_at_sentry-internal_slash_tracing";
+      packageName = "@sentry-internal/tracing";
+      version = "7.73.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@sentry-internal/tracing/-/tracing-7.73.0.tgz";
+        sha512 = "ig3WL/Nqp8nRQ52P205NaypGKNfIl/G+cIqge9xPW6zfRb5kJdM1YParw9GSJ1SPjEZBkBORGAML0on5H2FILw==";
+      };
+    };
     "@sentry/core-6.19.7" = {
       name = "_at_sentry_slash_core";
       packageName = "@sentry/core";
@@ -9274,6 +9283,15 @@ let
         sha512 = "tOfZ/umqB2AcHPGbIrsFLcvApdTm9ggpi/kQZFkej7kMphjT+SGBiQfYtjyg9jcRW+ilAR4JXC9BGKsdEQ+8Vw==";
       };
     };
+    "@sentry/core-7.73.0" = {
+      name = "_at_sentry_slash_core";
+      packageName = "@sentry/core";
+      version = "7.73.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@sentry/core/-/core-7.73.0.tgz";
+        sha512 = "9FEz4Gq848LOgVN2OxJGYuQqxv7cIVw69VlAzWHEm3njt8mjvlTq+7UiFsGRo84+59V2FQuHxzA7vVjl90WfSg==";
+      };
+    };
     "@sentry/hub-6.19.7" = {
       name = "_at_sentry_slash_hub";
       packageName = "@sentry/hub";
@@ -9301,6 +9319,15 @@ let
         sha512 = "gtmRC4dAXKODMpHXKfrkfvyBL3cI8y64vEi3fDD046uqYcrWdgoQsffuBbxMAizc6Ez1ia+f0Flue6p15Qaltg==";
       };
     };
+    "@sentry/node-7.73.0" = {
+      name = "_at_sentry_slash_node";
+      packageName = "@sentry/node";
+      version = "7.73.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@sentry/node/-/node-7.73.0.tgz";
+        sha512 = "i50bRfmgkRRx0XXUbg9jGD/RuznDJxJXc4rBILhoJuhl+BjRIaoXA3ayplfJn8JLZxsNh75uJaCq4IUK70SORw==";
+      };
+    };
     "@sentry/types-6.19.7" = {
       name = "_at_sentry_slash_types";
       packageName = "@sentry/types";
@@ -9310,6 +9337,15 @@ let
         sha512 = "jH84pDYE+hHIbVnab3Hr+ZXr1v8QABfhx39KknxqKWr2l0oEItzepV0URvbEhB446lk/S/59230dlUUIBGsXbg==";
       };
     };
+    "@sentry/types-7.73.0" = {
+      name = "_at_sentry_slash_types";
+      packageName = "@sentry/types";
+      version = "7.73.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@sentry/types/-/types-7.73.0.tgz";
+        sha512 = "/v8++bly8jW7r4cP2wswYiiVpn7eLLcqwnfPUMeCQze4zj3F3nTRIKc9BGHzU0V+fhHa3RwRC2ksqTGq1oJMDg==";
+      };
+    };
     "@sentry/utils-6.19.7" = {
       name = "_at_sentry_slash_utils";
       packageName = "@sentry/utils";
@@ -9319,6 +9355,15 @@ let
         sha512 = "z95ECmE3i9pbWoXQrD/7PgkBAzJYR+iXtPuTkpBjDKs86O3mT+PXOT3BAn79w2wkn7/i3vOGD2xVr1uiMl26dA==";
       };
     };
+    "@sentry/utils-7.73.0" = {
+      name = "_at_sentry_slash_utils";
+      packageName = "@sentry/utils";
+      version = "7.73.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@sentry/utils/-/utils-7.73.0.tgz";
+        sha512 = "h3ZK/qpf4k76FhJV9uiSbvMz3V/0Ovy94C+5/9UgPMVCJXFmVsdw8n/dwANJ7LupVPfYP23xFGgebDMFlK1/2w==";
+      };
+    };
     "@serialport/binding-mock-10.2.2" = {
       name = "_at_serialport_slash_binding-mock";
       packageName = "@serialport/binding-mock";
@@ -9760,13 +9805,13 @@ let
         sha512 = "JhJJU1ULLsn5kxKfFe8zOF2tibjxlPIvIB71Kn20aa/OFs+lvXBR0hBGswpovyYyckXH3qU8VxuIOEuS+2G+3A==";
       };
     };
-    "@smithy/fetch-http-handler-2.2.0" = {
+    "@smithy/fetch-http-handler-2.2.1" = {
       name = "_at_smithy_slash_fetch-http-handler";
       packageName = "@smithy/fetch-http-handler";
-      version = "2.2.0";
+      version = "2.2.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@smithy/fetch-http-handler/-/fetch-http-handler-2.2.0.tgz";
-        sha512 = "P2808PM0CsEkXj3rnQAi3QyqRbAAi8iuePYUB5GveJ+dVd1WMv03NM+CYCI14IGXt1j/r7jHGvMJHO+Gv+kdMQ==";
+        url = "https://registry.npmjs.org/@smithy/fetch-http-handler/-/fetch-http-handler-2.2.1.tgz";
+        sha512 = "bXyM8PBAIKxVV++2ZSNBEposTDjFQ31XWOdHED+2hWMNvJHUoQqFbECg/uhcVOa6vHie2/UnzIZfXBSTpDBnEw==";
       };
     };
     "@smithy/hash-blob-browser-2.0.10" = {
@@ -9949,13 +9994,13 @@ let
         sha512 = "S6gcP4IXfO/VMswovrhxPpqvQvMal7ZRjM4NvblHSPpE5aNBYx67UkHFF3kg0hR3tJKqNpBGbxwq0gzpdHKLRA==";
       };
     };
-    "@smithy/smithy-client-2.1.8" = {
+    "@smithy/smithy-client-2.1.9" = {
       name = "_at_smithy_slash_smithy-client";
       packageName = "@smithy/smithy-client";
-      version = "2.1.8";
+      version = "2.1.9";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@smithy/smithy-client/-/smithy-client-2.1.8.tgz";
-        sha512 = "Puuc4wuhdTSs8wstkNJ/JtpaFwIh0qDE27zawfRVzzjpXprpT+4wROqO2+NVoZ+6GKv7kz7QgZx6AI5325bSeQ==";
+        url = "https://registry.npmjs.org/@smithy/smithy-client/-/smithy-client-2.1.9.tgz";
+        sha512 = "HTicQSn/lOcXKJT+DKJ4YMu51S6PzbWsO8Z6Pwueo30mSoFKXg5P0BDkg2VCDqCVR0mtddM/F6hKhjW6YAV/yg==";
       };
     };
     "@smithy/types-2.3.4" = {
@@ -10021,22 +10066,22 @@ let
         sha512 = "xCQ6UapcIWKxXHEU4Mcs2s7LcFQRiU3XEluM2WcCjjBtQkUN71Tb+ydGmJFPxMUrW/GWMgQEEGipLym4XG0jZg==";
       };
     };
-    "@smithy/util-defaults-mode-browser-2.0.12" = {
+    "@smithy/util-defaults-mode-browser-2.0.13" = {
       name = "_at_smithy_slash_util-defaults-mode-browser";
       packageName = "@smithy/util-defaults-mode-browser";
-      version = "2.0.12";
+      version = "2.0.13";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@smithy/util-defaults-mode-browser/-/util-defaults-mode-browser-2.0.12.tgz";
-        sha512 = "BCsFPdNThMS2312/Zj3/TtFsXfO2BwkbDNsoWbdtZ0cAv9cE6vqGKllYXmq2Gj6u+Vv8V3wUgBUicNol6s/7Sg==";
+        url = "https://registry.npmjs.org/@smithy/util-defaults-mode-browser/-/util-defaults-mode-browser-2.0.13.tgz";
+        sha512 = "UmmOdUzaQjqdsl1EjbpEaQxM0VDFqTj6zDuI26/hXN7L/a1k1koTwkYpogHMvunDX3fjrQusg5gv1Td4UsGyog==";
       };
     };
-    "@smithy/util-defaults-mode-node-2.0.14" = {
+    "@smithy/util-defaults-mode-node-2.0.15" = {
       name = "_at_smithy_slash_util-defaults-mode-node";
       packageName = "@smithy/util-defaults-mode-node";
-      version = "2.0.14";
+      version = "2.0.15";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@smithy/util-defaults-mode-node/-/util-defaults-mode-node-2.0.14.tgz";
-        sha512 = "EtomtYsWDkBGs0fLeF+7N2df+zIqGix+O4llWqQD+97rbo2hk+GBWeZzBkujKrzFeXNUbPkFqfvZPLdoq4S4XQ==";
+        url = "https://registry.npmjs.org/@smithy/util-defaults-mode-node/-/util-defaults-mode-node-2.0.15.tgz";
+        sha512 = "g6J7MHAibVPMTlXyH3mL+Iet4lMJKFVhsOhJmn+IKG81uy9m42CkRSDlwdQSJAcprLQBIaOPdFxNXQvrg2w1Uw==";
       };
     };
     "@smithy/util-hex-encoding-2.0.0" = {
@@ -10066,13 +10111,13 @@ let
         sha512 = "gw+czMnj82i+EaH7NL7XKkfX/ZKrCS2DIWwJFPKs76bMgkhf0y1C94Lybn7f8GkBI9lfIOUdPYtzm19zQOC8sw==";
       };
     };
-    "@smithy/util-stream-2.0.13" = {
+    "@smithy/util-stream-2.0.14" = {
       name = "_at_smithy_slash_util-stream";
       packageName = "@smithy/util-stream";
-      version = "2.0.13";
+      version = "2.0.14";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@smithy/util-stream/-/util-stream-2.0.13.tgz";
-        sha512 = "aeua6pN0WMdQtZNRRJ8J+mop57fezLMsApYbk5Q3q11pyHwZypVPuKoelr7K9PMJZcuYk90dQyUsUAd7hTCeRg==";
+        url = "https://registry.npmjs.org/@smithy/util-stream/-/util-stream-2.0.14.tgz";
+        sha512 = "XjvlDYe+9DieXhLf7p+EgkXwFtl34kHZcWfHnc5KaILbhyVfDLWuqKTFx6WwCFqb01iFIig8trGwExRIqqkBYg==";
       };
     };
     "@smithy/util-uri-escape-2.0.0" = {
@@ -10246,13 +10291,13 @@ let
         sha512 = "76n/HETr3UinVl/xLNldrH9p0JNoD8Gz4K75J6E4OHp4xD0P+BA2e8+W30HjIvqm1LJdLU2BNma0ioy+q3B9RA==";
       };
     };
-    "@stoplight/spectral-rulesets-1.17.0" = {
+    "@stoplight/spectral-rulesets-1.18.0" = {
       name = "_at_stoplight_slash_spectral-rulesets";
       packageName = "@stoplight/spectral-rulesets";
-      version = "1.17.0";
+      version = "1.18.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@stoplight/spectral-rulesets/-/spectral-rulesets-1.17.0.tgz";
-        sha512 = "fRWunqvtP9k0vRonwqXQ663Xt1UfmOZRdaO+S02zA3mlKdA5a1vBQjVV9QYK70TXWmqUfmabc1G35FHNT+7iRw==";
+        url = "https://registry.npmjs.org/@stoplight/spectral-rulesets/-/spectral-rulesets-1.18.0.tgz";
+        sha512 = "7LiCteW5pofMuBtf1BO+Ig5pT1XV9oqGrUjqWwSqD6jcy8ejE45pOQpef4h4um9tj3Y+tewfdbthLjhu8sdoeA==";
       };
     };
     "@stoplight/spectral-runtime-1.1.2" = {
@@ -11398,6 +11443,15 @@ let
         sha512 = "0yQLzYhCqGz7CQPE3iDmYjhb7KMBFOP+tBkyw+/Y2YyDI5wpS7itXXxneN1zSsUwWx3Ji6YiVYrhAnpQGS/vkw==";
       };
     };
+    "@types/mute-stream-0.0.2" = {
+      name = "_at_types_slash_mute-stream";
+      packageName = "@types/mute-stream";
+      version = "0.0.2";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@types/mute-stream/-/mute-stream-0.0.2.tgz";
+        sha512 = "FpiGjk6+IOrN0lZEfUUjdra1csU1VxwYFj4S0Zj+TJpu5x5mZW30RkEZojTadrNZHNmpCHgoE62IQZAH0OeuIA==";
+      };
+    };
     "@types/nanoid-3.0.0" = {
       name = "_at_types_slash_nanoid";
       packageName = "@types/nanoid";
@@ -11461,13 +11515,13 @@ let
         sha512 = "XAMpaw1s1+6zM+jn2tmw8MyaRDIJfXxqmIQIS0HfoGYPuf7dUWeiUKopwq13KFX9lEp1+THGtlaaYx39Nxr58g==";
       };
     };
-    "@types/node-16.18.55" = {
+    "@types/node-16.18.57" = {
       name = "_at_types_slash_node";
       packageName = "@types/node";
-      version = "16.18.55";
+      version = "16.18.57";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@types/node/-/node-16.18.55.tgz";
-        sha512 = "Y1zz/LIuJek01+hlPNzzXQhmq/Z2BCP96j18MSXC0S0jSu/IG4FFxmBs7W4/lI2vPJ7foVfEB0hUVtnOjnCiTg==";
+        url = "https://registry.npmjs.org/@types/node/-/node-16.18.57.tgz";
+        sha512 = "piPoDozdPaX1hNWFJQzzgWqE40gh986VvVx/QO9RU4qYRE55ld7iepDVgZ3ccGUw0R4wge0Oy1dd+3xOQNkkUQ==";
       };
     };
     "@types/node-16.9.1" = {
@@ -11479,13 +11533,13 @@ let
         sha512 = "QpLcX9ZSsq3YYUUnD3nFDY8H7wctAhQj/TFKL8Ya8v5fMm3CFXxo8zStsLAl780ltoYoo1WvKUVGBQK+1ifr7g==";
       };
     };
-    "@types/node-18.18.1" = {
+    "@types/node-18.18.3" = {
       name = "_at_types_slash_node";
       packageName = "@types/node";
-      version = "18.18.1";
+      version = "18.18.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@types/node/-/node-18.18.1.tgz";
-        sha512 = "3G42sxmm0fF2+Vtb9TJQpnjmP+uKlWvFa8KoEGquh4gqRmoUG/N0ufuhikw6HEsdG2G2oIKhog1GCTfz9v5NdQ==";
+        url = "https://registry.npmjs.org/@types/node/-/node-18.18.3.tgz";
+        sha512 = "0OVfGupTl3NBFr8+iXpfZ8NR7jfFO+P1Q+IO/q0wbo02wYkP5gy36phojeYWpLQ6WAMjl+VfmqUk2YbUfp0irA==";
       };
     };
     "@types/node-20.5.1" = {
@@ -11506,22 +11560,13 @@ let
         sha512 = "PcGNd//40kHAS3sTlzKB9C9XL4K0sTup8nbG5lC14kzEteTNuAFh9u5nA0o5TWnSG2r/JNPRXFVcHJIIeRlmqQ==";
       };
     };
-    "@types/node-20.8.0" = {
+    "@types/node-20.8.2" = {
       name = "_at_types_slash_node";
       packageName = "@types/node";
-      version = "20.8.0";
+      version = "20.8.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@types/node/-/node-20.8.0.tgz";
-        sha512 = "LzcWltT83s1bthcvjBmiBvGJiiUe84NWRHkw+ZV6Fr41z2FbIzvc815dk2nQ3RAKMuN2fkenM/z3Xv2QzEpYxQ==";
-      };
-    };
-    "@types/node-20.8.1" = {
-      name = "_at_types_slash_node";
-      packageName = "@types/node";
-      version = "20.8.1";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@types/node/-/node-20.8.1.tgz";
-        sha512 = "iN6stS2QGMl50pjH0h/dIfmcEUogljAreQZ+cubPw3ISWp5fJrZw9NOh/sDHJfw92A41hCU+Ls5zTIsNYzcnuA==";
+        url = "https://registry.npmjs.org/@types/node/-/node-20.8.2.tgz";
+        sha512 = "Vvycsc9FQdwhxE3y3DzeIxuEJbWGDsnrxvMADzTDF/lcdR9/K+AQIeAghTQsHtotg/q0j3WEOYS/jQgSdWue3w==";
       };
     };
     "@types/node-6.14.13" = {
@@ -11623,13 +11668,13 @@ let
         sha512 = "Ee0Jt4sbJxMu1iDcetZEIKQr99J1Zfb6D4F3qfUWoR1JpInkY1Wdg4WwCyBjL257D0+jGqSl1twBjV8iCaC0Aw==";
       };
     };
-    "@types/react-dom-18.2.8" = {
+    "@types/react-dom-18.2.9" = {
       name = "_at_types_slash_react-dom";
       packageName = "@types/react-dom";
-      version = "18.2.8";
+      version = "18.2.9";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@types/react-dom/-/react-dom-18.2.8.tgz";
-        sha512 = "bAIvO5lN/U8sPGvs1Xm61rlRHHaq5rp5N3kp9C+NJ/Q41P8iqjkXSu0+/qu8POsjH9pNWb0OYabFez7taP7omw==";
+        url = "https://registry.npmjs.org/@types/react-dom/-/react-dom-18.2.9.tgz";
+        sha512 = "6nNhVzZ9joQ6F7lozrASuQKC0Kf6ArYMU+DqA2ZrUbB+d+9lC6ZLn1GxiEBI1edmAwvTULtuJ6uPZpv3XudwUg==";
       };
     };
     "@types/readdir-glob-1.1.2" = {
@@ -12100,13 +12145,13 @@ let
         sha512 = "1O/biKiVhhn0EtvDF4UOvz325K4RrLupfL8rHcmqD2TBLv4qVDWQuzx4JGa1FfqjjRb+C9TNZ6w19f32Mq85Ug==";
       };
     };
-    "@vercel/build-utils-7.2.1" = {
+    "@vercel/build-utils-7.2.2" = {
       name = "_at_vercel_slash_build-utils";
       packageName = "@vercel/build-utils";
-      version = "7.2.1";
+      version = "7.2.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/build-utils/-/build-utils-7.2.1.tgz";
-        sha512 = "WCqSBCPNlANEOsmroCzCZq6ZxArV20RHBbdaZzhZjkGtEReSZx5BSOsrnkewFJFuu5pNGYegAaVi0VCkA1irZQ==";
+        url = "https://registry.npmjs.org/@vercel/build-utils/-/build-utils-7.2.2.tgz";
+        sha512 = "CUMgVKTJCba5tGe+KZaVvwGUCsuSeuNEmPIzMggIMDtzdqllRu8+QjjIhEI+unHoYvUgGfen6Z5lMeMo9Ne0qQ==";
       };
     };
     "@vercel/error-utils-2.0.1" = {
@@ -12136,22 +12181,22 @@ let
         sha512 = "iTEA0vY6RBPuEzkwUTVzSHDATo1aF6bdLLspI68mQ/BTbi5UQEGjpjyzdKOVcSYApDtFU6M6vypZ1t4vIEnHvw==";
       };
     };
-    "@vercel/gatsby-plugin-vercel-builder-2.0.6" = {
+    "@vercel/gatsby-plugin-vercel-builder-2.0.7" = {
       name = "_at_vercel_slash_gatsby-plugin-vercel-builder";
       packageName = "@vercel/gatsby-plugin-vercel-builder";
-      version = "2.0.6";
+      version = "2.0.7";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/gatsby-plugin-vercel-builder/-/gatsby-plugin-vercel-builder-2.0.6.tgz";
-        sha512 = "ne6Xkqm/Naxc6KON3RwhE3irJVevCRwdMp+VMSXgC8ik+q9tWxtmMa4tbdnregKWEk1cw3ToHN6MkXRdcchpYA==";
+        url = "https://registry.npmjs.org/@vercel/gatsby-plugin-vercel-builder/-/gatsby-plugin-vercel-builder-2.0.7.tgz";
+        sha512 = "hzaWLdBeb/QnGRE17ldaxeXMTLroaiJTlaW2G3HwvaK8sXA9e+jmcfAw8fjN3BNMnkFU523CnE7InqmjKH4TfQ==";
       };
     };
-    "@vercel/go-3.0.2" = {
+    "@vercel/go-3.0.3" = {
       name = "_at_vercel_slash_go";
       packageName = "@vercel/go";
-      version = "3.0.2";
+      version = "3.0.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/go/-/go-3.0.2.tgz";
-        sha512 = "g1i1X/h6SfIiCj+wVfNPZPqxhoOQbQXDximoGywTgKpRWZD40ReAjYIL4siemsHHX26ihhaJX2eHX8vWyQ57EQ==";
+        url = "https://registry.npmjs.org/@vercel/go/-/go-3.0.3.tgz";
+        sha512 = "XhrmpsACxNo64ojhscL//Mq+XEfm3VXlx/UIUcHzJJXdvFnz7DEzh1zs0AtdpVgZbYhPQ7rW3GIejaHrIJnN5w==";
       };
     };
     "@vercel/hydrogen-1.0.1" = {
@@ -12163,31 +12208,31 @@ let
         sha512 = "4PYk4LeIWPTjGtgnxvB0Hdw7aqCau843/96K2xX3z9pa0Hn//pUnZBMz2jrs5MRseCm1Li1LdQAK3u8/vaUnVQ==";
       };
     };
-    "@vercel/next-4.0.8" = {
+    "@vercel/next-4.0.10" = {
       name = "_at_vercel_slash_next";
       packageName = "@vercel/next";
-      version = "4.0.8";
+      version = "4.0.10";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/next/-/next-4.0.8.tgz";
-        sha512 = "rKP63aGivXyw6ihNL+P67qxIQ0de5OTzGV5s650GzkF1RwNLs3coy1NSWlspWL3SlaAXwqWJSIQmhcA8EYaSKA==";
+        url = "https://registry.npmjs.org/@vercel/next/-/next-4.0.10.tgz";
+        sha512 = "+Z+R7Dev1OFU9Rm8R4h34W0/RdSHeZ4dvkv50lS7TneRj1Ab1zLlqupyG0tEdSP5/Nvb/OZ4ixvTiLqw9oo8oA==";
       };
     };
-    "@vercel/nft-0.24.1" = {
+    "@vercel/nft-0.24.2" = {
       name = "_at_vercel_slash_nft";
       packageName = "@vercel/nft";
-      version = "0.24.1";
+      version = "0.24.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/nft/-/nft-0.24.1.tgz";
-        sha512 = "bGYrA/w98LNl9edxXcAezKs+Ixa2a+RkAvxXK38gH3815v+WkNa2AGY+wQv59vu2f9il9+zIKj6YrnlYIbh+jA==";
+        url = "https://registry.npmjs.org/@vercel/nft/-/nft-0.24.2.tgz";
+        sha512 = "KhY3Ky/lCqE+fHpOXiKOLnXYJ49PZh1dyDSfVtZhmYtmica0NQgyO6kPOAGDNWqD9IOBx8hb65upxxjfnfa1JA==";
       };
     };
-    "@vercel/node-3.0.6" = {
+    "@vercel/node-3.0.7" = {
       name = "_at_vercel_slash_node";
       packageName = "@vercel/node";
-      version = "3.0.6";
+      version = "3.0.7";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/node/-/node-3.0.6.tgz";
-        sha512 = "QYsmc5rtuyjSAryAo4qRwsEw9NXhapAbF/OBM0Fdq3kPiwHDfbElJpb7UbeQH19u3q4d+E7Z6wZTbO6bsrzw4g==";
+        url = "https://registry.npmjs.org/@vercel/node/-/node-3.0.7.tgz";
+        sha512 = "0KrDGi6z+qPtCyC7wSHmHDU/ot352AJpAeAO1OIEYqYFsYwzvwuyu7TbGGwiUbtolij4/EBUCls3YmwADM/vKw==";
       };
     };
     "@vercel/python-4.0.2" = {
@@ -12199,22 +12244,22 @@ let
         sha512 = "mmUeR3GBuDnaJK3IIHRoPl3bNevcWO3N/YrNAx+zxLPSHzfzmCLZbFVVXbzoKBi/cALiOPcApVhlQXwU26y7xg==";
       };
     };
-    "@vercel/redwood-2.0.3" = {
+    "@vercel/redwood-2.0.4" = {
       name = "_at_vercel_slash_redwood";
       packageName = "@vercel/redwood";
-      version = "2.0.3";
+      version = "2.0.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/redwood/-/redwood-2.0.3.tgz";
-        sha512 = "efUqJjRxRhB+nw6OpYw3ptQyXAoWKA/qnzz1UKWfcL2yunCDrdvh2IL3O+Kjt2YqixJAH6DTK1B8lc6NhMoY/g==";
+        url = "https://registry.npmjs.org/@vercel/redwood/-/redwood-2.0.4.tgz";
+        sha512 = "f0dzR8xQ34MKTzLmUygfu6vngCaRozN0z2Aao1sQ7sIC0+UExgiL0qJ9syejWwDv7IxK4yZ0w1WvztrHtAMa9Q==";
       };
     };
-    "@vercel/remix-builder-2.0.8" = {
+    "@vercel/remix-builder-2.0.9" = {
       name = "_at_vercel_slash_remix-builder";
       packageName = "@vercel/remix-builder";
-      version = "2.0.8";
+      version = "2.0.9";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/remix-builder/-/remix-builder-2.0.8.tgz";
-        sha512 = "PQA4Iu47qKOEyOa0WqS3u9lSnVEGfq/9ZVY6+IlZfR1+bmCVx7c2PW7BOSBucwhn1qMD6TF2kka0fz48UXpVXQ==";
+        url = "https://registry.npmjs.org/@vercel/remix-builder/-/remix-builder-2.0.9.tgz";
+        sha512 = "/wgZrnKGZYJ8Z1tgAQc2UUhF+51tGwSHw9PnAhnaY5KclLiBrnXSjKqUAXW8GyaM4IB1ZjPXoI5oARKKUGu8kQ==";
       };
     };
     "@vercel/routing-utils-3.0.0" = {
@@ -12235,13 +12280,13 @@ let
         sha512 = "MqFynhtZ905L210DWAbgkiEQEK39LTtp9eL2Nm6PjzhjNzU6hV0UfK8Z24vU9CC6J4mrUTTZx396fH7XTYJWqg==";
       };
     };
-    "@vercel/static-build-2.0.7" = {
+    "@vercel/static-build-2.0.8" = {
       name = "_at_vercel_slash_static-build";
       packageName = "@vercel/static-build";
-      version = "2.0.7";
+      version = "2.0.8";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/static-build/-/static-build-2.0.7.tgz";
-        sha512 = "MjEgxf9HaK7tjVqS/bSlVSGBxFw3hNHdrVEoGJNwMZEfocgBiFxFGaw0Vxki8FTs+F3cciXdxwi6+O1bjj91GA==";
+        url = "https://registry.npmjs.org/@vercel/static-build/-/static-build-2.0.8.tgz";
+        sha512 = "46//Pxez7mc+UdOZgNv6y9lPSBehMdvCxajb/nvquptDMNH543Itospu9lyt448EQoS7HVE1NSPI21iiCboqvA==";
       };
     };
     "@vercel/static-config-3.0.0" = {
@@ -12568,6 +12613,24 @@ let
         sha512 = "m0v6oKpup2nMSehwA6Uuu+j+wEwcy7QmwMkVNVfrV9P2qE5KshC6RwOCq8fjGS/Eak/uNb8AaWekfiXxbBB6gQ==";
       };
     };
+    "@vue/language-core-1.8.15" = {
+      name = "_at_vue_slash_language-core";
+      packageName = "@vue/language-core";
+      version = "1.8.15";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@vue/language-core/-/language-core-1.8.15.tgz";
+        sha512 = "zche5Aw8kkvp3YaghuLiOZyVIpoWHjSQ0EfjxGSsqHOPMamdCoa9x3HtbenpR38UMUoKJ88wiWuiOrV3B/Yq+A==";
+      };
+    };
+    "@vue/language-service-1.8.15" = {
+      name = "_at_vue_slash_language-service";
+      packageName = "@vue/language-service";
+      version = "1.8.15";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@vue/language-service/-/language-service-1.8.15.tgz";
+        sha512 = "n9K7+meGqzN+t4iG3fNcUUNxnhVS1in9egVnFHTdb67NR4MT4vpLBke7EXUKHFkKAGrB0ZkEEPKTr5+qe4AwoQ==";
+      };
+    };
     "@vue/reactivity-3.3.4" = {
       name = "_at_vue_slash_reactivity";
       packageName = "@vue/reactivity";
@@ -14053,13 +14116,13 @@ let
         sha512 = "GrTZLRpmp6wIC2ztrWW9MjjTgSKccffgFagbNDOX95/dcjEcYZibYTeaOntySQLcdw1ztBoFkviiUvTMbb9MYg==";
       };
     };
-    "all-package-names-2.0.748" = {
+    "all-package-names-2.0.750" = {
       name = "all-package-names";
       packageName = "all-package-names";
-      version = "2.0.748";
+      version = "2.0.750";
       src = fetchurl {
-        url = "https://registry.npmjs.org/all-package-names/-/all-package-names-2.0.748.tgz";
-        sha512 = "/aaO1fGUeOqYYDV6bN6u1Pd3vgk3w8nVxYNzXAkkTTai61lwBhwb6j0XDNrd8rUjibLcJCn21fXgGYLPTClnzw==";
+        url = "https://registry.npmjs.org/all-package-names/-/all-package-names-2.0.750.tgz";
+        sha512 = "Dvz+Vt68UYH8nMbPBwYgKhsa4BsTUx+cDQorEn8SDHi5Uj9PmEqQgu7vrqZvK0P4l1nn8tbQNFs7s9XxEm1p3w==";
       };
     };
     "amdefine-1.0.1" = {
@@ -15664,13 +15727,13 @@ let
         sha512 = "bSOfBCVPQ/0NWYpPl34MgqMbJf0eO6PsyVlmjbStlba+98hnE6X7z67tawBRot7S+qH3L49KW2u6dfJjvhDfdQ==";
       };
     };
-    "aws-sdk-2.1468.0" = {
+    "aws-sdk-2.1469.0" = {
       name = "aws-sdk";
       packageName = "aws-sdk";
-      version = "2.1468.0";
+      version = "2.1469.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/aws-sdk/-/aws-sdk-2.1468.0.tgz";
-        sha512 = "1DAa0UA779M0VyKKPjTPDtox4KOyFrHnGDLbJrDKzqylC+O0DMR4kh9Oy2vfErhwFwsiPUvWgkknddVS+igVGA==";
+        url = "https://registry.npmjs.org/aws-sdk/-/aws-sdk-2.1469.0.tgz";
+        sha512 = "17X0v34mHxqfz+HhIkH1I6p0BCWsvGVSZf1KHVlVZdrzYEHFrdhpLHayYvpzq26FrbL1FvfN6sYGqrxZyvxRGg==";
       };
     };
     "aws-sign2-0.7.0" = {
@@ -17932,13 +17995,13 @@ let
         sha512 = "bsTwuIg/BZZK/vreVTYYbSWoe2F+71P7K5QGEX+pT250DZbfU1MQ5prOKpPR+LL6uWKK3KMwMCAS74QB3Um1uw==";
       };
     };
-    "caniuse-lite-1.0.30001542" = {
+    "caniuse-lite-1.0.30001543" = {
       name = "caniuse-lite";
       packageName = "caniuse-lite";
-      version = "1.0.30001542";
+      version = "1.0.30001543";
       src = fetchurl {
-        url = "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001542.tgz";
-        sha512 = "UrtAXVcj1mvPBFQ4sKd38daP8dEcXXr5sQe6QNNinaPd0iA/cxg9/l3VrSdL73jgw5sKyuQ6jNgiKO12W3SsVA==";
+        url = "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001543.tgz";
+        sha512 = "qxdO8KPWPQ+Zk6bvNpPeQIOH47qZSYdFZd6dXQzb2KzhnSXju4Kd7H1PkSJx6NICSMgo/IhRZRhhfPTHYpJUCA==";
       };
     };
     "canvas-2.11.2" = {
@@ -18067,31 +18130,31 @@ let
         sha512 = "eyrF0jiFpY+3drT6383f1qhkbGsLSifNAjA61IUjZjmLCWjItY6LB9ft9YhoDgwfmclB2zhu51Lc7+95b8NRAg==";
       };
     };
-    "cdk8s-2.66.1" = {
+    "cdk8s-2.66.3" = {
       name = "cdk8s";
       packageName = "cdk8s";
-      version = "2.66.1";
+      version = "2.66.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/cdk8s/-/cdk8s-2.66.1.tgz";
-        sha512 = "lm4eASTSRigaj9dYlSCG/F+O8O5/nLH5IEl3j+IxirPb9Y46nwIdx3JD7l+xwprCSgWQXfUJTxizOS0Gm1uE8g==";
+        url = "https://registry.npmjs.org/cdk8s/-/cdk8s-2.66.3.tgz";
+        sha512 = "AgwiO3loJWqI87LVRCoWV1q3sG24JYV1HQ7lf5gnONVVoaw4D9Oh5eNlJKPAM/kxqTwNj+qul/47C3ip/qPNgQ==";
       };
     };
-    "cdk8s-plus-25-2.22.24" = {
+    "cdk8s-plus-25-2.22.26" = {
       name = "cdk8s-plus-25";
       packageName = "cdk8s-plus-25";
-      version = "2.22.24";
+      version = "2.22.26";
       src = fetchurl {
-        url = "https://registry.npmjs.org/cdk8s-plus-25/-/cdk8s-plus-25-2.22.24.tgz";
-        sha512 = "HmRWcN70uf9AXD4dyWG4CfyhecY/puGkoJIQ4qmVWmGJEj2lZzAr2SP1QAe5SGrfqE2zjDKH7ghFKO7c/0rBzA==";
+        url = "https://registry.npmjs.org/cdk8s-plus-25/-/cdk8s-plus-25-2.22.26.tgz";
+        sha512 = "14CdhaILGdCnEtbturtkjh/f3nwf75GCPeuV55RFaOljzFeEqOpVXXPKRXEHuxQO6BNIw7P1tOcBXcQxKCWofA==";
       };
     };
-    "cdktf-0.18.0" = {
+    "cdktf-0.18.1" = {
       name = "cdktf";
       packageName = "cdktf";
-      version = "0.18.0";
+      version = "0.18.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/cdktf/-/cdktf-0.18.0.tgz";
-        sha512 = "iTWy2g0mCE2YW2hPxdWEzMwCVgyzDyheHWJTS4OcLZsR+lXETFX0lonoc5XGnX8CHBL4AbFY+EEqCUs5v7A4bQ==";
+        url = "https://registry.npmjs.org/cdktf/-/cdktf-0.18.1.tgz";
+        sha512 = "DNh3gNAgfpgrP8jbuwPPZs2he3Ad6zL/L+BuTx1uUoTW3dURmRjXnHjoi6yrTUT6DHdxKsy/JQotD5mnMMHGpA==";
       };
     };
     "center-align-0.1.3" = {
@@ -18589,13 +18652,13 @@ let
         sha512 = "5tK7EtrZ0N+OLFMthtqOj4fI2Jeb88C4CAZPu25LDVUgXJ0A3Js4PMGqrn0JU1W0Mh1/Z8wZzYPxqUrXeBboCQ==";
       };
     };
-    "ci-info-3.8.0" = {
+    "ci-info-3.9.0" = {
       name = "ci-info";
       packageName = "ci-info";
-      version = "3.8.0";
+      version = "3.9.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/ci-info/-/ci-info-3.8.0.tgz";
-        sha512 = "eXTggHWSooYhq49F2opQhuHWgzucfF2YgODK4e1566GQs5BIfP30B0oenwBJHfWxAs2fyPB1s7Mg949zLf61Yw==";
+        url = "https://registry.npmjs.org/ci-info/-/ci-info-3.9.0.tgz";
+        sha512 = "NIxF55hv4nSqQswkAeiOi1r83xy8JldOFDTWiug55KBu9Jnblncd2U6ViHmYgHf01TPZS77NJBhBMKdWj9HQMQ==";
       };
     };
     "cipher-base-1.0.4" = {
@@ -24350,13 +24413,13 @@ let
         sha512 = "XofXdikjYI7MVBcnXeoOvRR+yFFFHOLs3J7PF5KYQweigtgLshcH4W660PsvHr4lYZ03JBpLyEcUB8DzHZ+BNw==";
       };
     };
-    "electron-to-chromium-1.4.538" = {
+    "electron-to-chromium-1.4.540" = {
       name = "electron-to-chromium";
       packageName = "electron-to-chromium";
-      version = "1.4.538";
+      version = "1.4.540";
       src = fetchurl {
-        url = "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.4.538.tgz";
-        sha512 = "1a2m63NEookb1beNFTGDihgF3CKL7ksZ7PSA0VloON5DpTEhnOVgaDes8xkrDhkXRxlcN8JymQDGnv+Nn+uvhg==";
+        url = "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.4.540.tgz";
+        sha512 = "aoCqgU6r9+o9/S7wkcSbmPRFi7OWZWiXS9rtjEd+Ouyu/Xyw5RSq2XN8s5Qp8IaFOLiRrhQCphCIjAxgG3eCAg==";
       };
     };
     "elegant-spinner-1.0.1" = {
@@ -27510,13 +27573,13 @@ let
         sha512 = "hcFKyUG57yWGAzu1CMt/dPzYZuv+jAJUT85bL8mrXvNe6hWj6yEHEc4EdcgiA6Z3oi1/9wXJdZPXF2dZNgwgOg==";
       };
     };
-    "filesize-10.0.12" = {
+    "filesize-10.1.0" = {
       name = "filesize";
       packageName = "filesize";
-      version = "10.0.12";
+      version = "10.1.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/filesize/-/filesize-10.0.12.tgz";
-        sha512 = "6RS9gDchbn+qWmtV2uSjo5vmKizgfCQeb5jKmqx8HyzA3MoLqqyQxN+QcjkGBJt7FjJ9qFce67Auyya5rRRbpw==";
+        url = "https://registry.npmjs.org/filesize/-/filesize-10.1.0.tgz";
+        sha512 = "GTLKYyBSDz3nPhlLVPjPWZCnhkd9TrrRArNcy8Z+J2cqScB7h2McAzR6NBX6nYOoWafql0roY8hrocxnZBv9CQ==";
       };
     };
     "filesize-6.4.0" = {
@@ -30202,13 +30265,13 @@ let
         sha512 = "VIZB+ibDhx7ObhAe7OVtoEbuP4h/MuOTHJ+J8h/eBXotJYl0fBgR72xDFCKgIh22OJZIOVNxBMWuhAr10r8HdA==";
       };
     };
-    "has-1.0.3" = {
+    "has-1.0.4" = {
       name = "has";
       packageName = "has";
-      version = "1.0.3";
+      version = "1.0.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/has/-/has-1.0.3.tgz";
-        sha512 = "f2dvO0VU6Oej7RkWJGrehjbzMAjFp5/VKPp5tTpWIV4JHHZK1/BxbFRtf/siA2SWTe09caDmVtYYzWEIbBS4zw==";
+        url = "https://registry.npmjs.org/has/-/has-1.0.4.tgz";
+        sha512 = "qdSAmqLF6209RFj4VVItywPMbm3vWylknmB3nvNiUIs72xAimcM8nVYxYr7ncvZq5qzk9MKIZR8ijqD/1QuYjQ==";
       };
     };
     "has-ansi-2.0.0" = {
@@ -34468,13 +34531,13 @@ let
         sha512 = "b2Zna/wGIyTzi0Gemg27JYUaRyTyBETw5GnqyVQMr71uojOYMrgkD2+Px3bG2ZFi7/zTUXJSDoGoBOhMixq7tg==";
       };
     };
-    "joi-17.10.2" = {
+    "joi-17.11.0" = {
       name = "joi";
       packageName = "joi";
-      version = "17.10.2";
+      version = "17.11.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/joi/-/joi-17.10.2.tgz";
-        sha512 = "hcVhjBxRNW/is3nNLdGLIjkgXetkeGc2wyhydhz8KumG23Aerk4HPjU5zaPAMRqXQFc0xNqXTC7+zQjxr0GlKA==";
+        url = "https://registry.npmjs.org/joi/-/joi-17.11.0.tgz";
+        sha512 = "NgB+lZLNoqISVy1rZocE9PZI36bL/77ie924Ri43yEvi9GUUMPeyVIr8KdFTMUlby1p0PBYMk9spIxEUQYqrJQ==";
       };
     };
     "joi-17.7.0" = {
@@ -46998,13 +47061,13 @@ let
         sha512 = "pMpnA0qRdFp32b1sJl1wOJNxZLQ2cbQx+k6tjNtZ8CpvVhNqEPRgivZ2WOUev2YMajecdH7ctUPDvEe87nariQ==";
       };
     };
-    "pyright-1.1.329" = {
+    "pyright-1.1.330" = {
       name = "pyright";
       packageName = "pyright";
-      version = "1.1.329";
+      version = "1.1.330";
       src = fetchurl {
-        url = "https://registry.npmjs.org/pyright/-/pyright-1.1.329.tgz";
-        sha512 = "5AT98Mi0OYcDiQ5lD1nPJ3cq8gX/HHaXrQ5WjJ/QZkaJtGqnEdrUp5Gq5wBPipWgOnv/l5e50YScaaNDMjoy9Q==";
+        url = "https://registry.npmjs.org/pyright/-/pyright-1.1.330.tgz";
+        sha512 = "njXmRFlcYetFdAbbmUfafwn/RLN3BL8tlGMpqa29W18ogi6Pzynxue3pH/fWl4MQnWlCwsasIpTB//841fpPEw==";
       };
     };
     "q-1.5.1" = {
@@ -47547,13 +47610,13 @@ let
         sha512 = "/3IjMdb2L9QbBdWiW5e3P2/npwMBaU9mHCSCUzNln0ZCYbcfTsGbTJrU/kGemdH2IWmB2ioZ+zkxtmq6g09fGQ==";
       };
     };
-    "react-devtools-core-4.28.0" = {
+    "react-devtools-core-4.28.4" = {
       name = "react-devtools-core";
       packageName = "react-devtools-core";
-      version = "4.28.0";
+      version = "4.28.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/react-devtools-core/-/react-devtools-core-4.28.0.tgz";
-        sha512 = "E3C3X1skWBdBzwpOUbmXG8SgH6BtsluSMe+s6rRcujNKG1DGi8uIfhdhszkgDpAsMoE55hwqRUzeXCmETDBpTg==";
+        url = "https://registry.npmjs.org/react-devtools-core/-/react-devtools-core-4.28.4.tgz";
+        sha512 = "IUZKLv3CimeM07G3vX4H4loxVpByrzq3HvfTX7v9migalwvLs9ZY5D3S3pKR33U+GguYfBBdMMZyToFhsSE/iQ==";
       };
     };
     "react-dom-18.2.0" = {
@@ -54316,13 +54379,13 @@ let
         sha512 = "flFL3m4wuixmf6IfhFJd1YPiLiMuxEc8uHRM1buzIeZPm22Au2pDqBJQgdo7n1WfPU1ONFGv7YDwpFBmHGF6lg==";
       };
     };
-    "terser-5.20.0" = {
+    "terser-5.21.0" = {
       name = "terser";
       packageName = "terser";
-      version = "5.20.0";
+      version = "5.21.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/terser/-/terser-5.20.0.tgz";
-        sha512 = "e56ETryaQDyebBwJIWYB2TT6f2EZ0fL0sW/JRXNMN26zZdKi2u/E/5my5lG6jNxym6qsrVXfFRmOdV42zlAgLQ==";
+        url = "https://registry.npmjs.org/terser/-/terser-5.21.0.tgz";
+        sha512 = "WtnFKrxu9kaoXuiZFSGrcAvvBqAdmKx0SFNmVNYdJamMu9yyN3I/QF0FbH4QcqJQ+y1CJnzxGIKH0cSj+FGYRw==";
       };
     };
     "terser-webpack-plugin-5.3.9" = {
@@ -55954,13 +56017,13 @@ let
         sha512 = "mI4WrpHsbCIcwT9cF4FZvr80QUeKvsUsUvKDoR+X/7XHQH98xYD8YHZg7ANtz2GtZt/CBq2QJ0thkGJMHfqc1w==";
       };
     };
-    "typescript-5.3.0-dev.20231002" = {
+    "typescript-5.3.0-dev.20231004" = {
       name = "typescript";
       packageName = "typescript";
-      version = "5.3.0-dev.20231002";
+      version = "5.3.0-dev.20231004";
       src = fetchurl {
-        url = "https://registry.npmjs.org/typescript/-/typescript-5.3.0-dev.20231002.tgz";
-        sha512 = "TQXM13rrDgID8W4Ok4KDQAqwLUjLcAXL+NKv0zJiIEQfa0bOM0yoRiSgvcjaCJ4lZT4bScrq3vHspVM2x8rkOQ==";
+        url = "https://registry.npmjs.org/typescript/-/typescript-5.3.0-dev.20231004.tgz";
+        sha512 = "deMSPmvpUJCz9hHInrVQeHJoYCI1tFP7qeUEKh6WouazlvGnLMbyyAHyKNfOBDjU2die9qfjwqtch3DF2aV4vQ==";
       };
     };
     "typescript-auto-import-cache-0.2.1" = {
@@ -56278,13 +56341,13 @@ let
         sha512 = "1D7w+fvRsqlQ9GscLBwcAJinqcZGHUKjbOmXdlE/v8BvEGXjeWAax+341q44EuTcHXXnfyKNbKRq4Lg7OzhMmg==";
       };
     };
-    "undici-5.25.3" = {
+    "undici-5.25.4" = {
       name = "undici";
       packageName = "undici";
-      version = "5.25.3";
+      version = "5.25.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/undici/-/undici-5.25.3.tgz";
-        sha512 = "7lmhlz3K1+IKB6IUjkdzV2l0jKY8/0KguEMdEpzzXCug5pEGIp3DxUg0DEN65DrVoxHiRKpPORC/qzX+UglSkQ==";
+        url = "https://registry.npmjs.org/undici/-/undici-5.25.4.tgz";
+        sha512 = "450yJxT29qKMf3aoudzFpIciqpx6Pji3hEWaXqXmanbXF58LTAGCKxcJjxMXWu3iG+Mudgo3ZUfDB6YDFd/dAw==";
       };
     };
     "unherit-1.1.3" = {
@@ -58339,13 +58402,13 @@ let
         sha512 = "NiibMgt6VJGJmyw7vtzhctDcfKch4e4n9TBeoWlirb7FMg9/1Ov9k+A5ZRAtywBpRPiyECvQRQllYM8dECegVA==";
       };
     };
-    "vite-4.4.9" = {
+    "vite-4.4.10" = {
       name = "vite";
       packageName = "vite";
-      version = "4.4.9";
+      version = "4.4.10";
       src = fetchurl {
-        url = "https://registry.npmjs.org/vite/-/vite-4.4.9.tgz";
-        sha512 = "2mbUn2LlUmNASWwSCNSJ/EG2HuSRTnVNaydp6vMCm5VIqJsjMfbIWtbH2kDuwUVW5mMUKKZvGPX/rqeqVvv1XA==";
+        url = "https://registry.npmjs.org/vite/-/vite-4.4.10.tgz";
+        sha512 = "TzIjiqx9BEXF8yzYdF2NTf1kFFbjMjUSV0LFZ3HyHoI3SGSPLnnFUKiIQtL3gl2AjHvMrprOvQ3amzaHgQlAxw==";
       };
     };
     "vite-code-inspector-plugin-0.1.9" = {
@@ -58429,6 +58492,15 @@ let
         sha512 = "Y4pfmNsIpkDTixJVdobRMDZm5Ax90magUCdYl6HUN0/RstxHb3ogEodTT1GtNmoek/YYTrxbWZYN/Yq49+9zdg==";
       };
     };
+    "volar-service-json-0.0.13" = {
+      name = "volar-service-json";
+      packageName = "volar-service-json";
+      version = "0.0.13";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/volar-service-json/-/volar-service-json-0.0.13.tgz";
+        sha512 = "1JVy/3jRY3bmZDaoLE0jk+rLrabYkUoNHodc0ir9T2VBIV4TK3jU9lee57HS9aoQoY0evI/XBdCqZHgxwz236A==";
+      };
+    };
     "volar-service-prettier-0.0.13" = {
       name = "volar-service-prettier";
       packageName = "volar-service-prettier";
@@ -58438,6 +58510,24 @@ let
         sha512 = "4V/v+oNXyoC4QRNCY6JDAD4BvVatuswyH8o7flgO/XHDRIG+WwGo8Avsbmq4TLktjBGFUa4Gb9aK9+RkznEEZQ==";
       };
     };
+    "volar-service-pug-0.0.13" = {
+      name = "volar-service-pug";
+      packageName = "volar-service-pug";
+      version = "0.0.13";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/volar-service-pug/-/volar-service-pug-0.0.13.tgz";
+        sha512 = "BAfyYtXZj+HTys0nTs81ivByGNdi7nAcSgWPDtKqy4H1Ts5gvfg0/hbLhv5KLJxsTONC3Ejw4vXDgCgQA/Vhiw==";
+      };
+    };
+    "volar-service-pug-beautify-0.0.13" = {
+      name = "volar-service-pug-beautify";
+      packageName = "volar-service-pug-beautify";
+      version = "0.0.13";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/volar-service-pug-beautify/-/volar-service-pug-beautify-0.0.13.tgz";
+        sha512 = "86W2FrgHhfX8LyF0wzhjTXOKz352FHfkofm6r6ZRw2rTM4RJ4RSHfnFjtK+jTcg59uM+8xAl9Tcb15APivXosg==";
+      };
+    };
     "volar-service-typescript-0.0.13" = {
       name = "volar-service-typescript";
       packageName = "volar-service-typescript";
@@ -58987,6 +59077,15 @@ let
         sha512 = "pps5DTFz9JiqidXMrPCf/Qt8sngQYzkU73CB4zLh5dsPlAMSm742+/zOR4MgKxuaZSPAwDFazSRhRCkpkywmCw==";
       };
     };
+    "vue-component-meta-1.8.15" = {
+      name = "vue-component-meta";
+      packageName = "vue-component-meta";
+      version = "1.8.15";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/vue-component-meta/-/vue-component-meta-1.8.15.tgz";
+        sha512 = "eQ2fdJ/sQuI/SZhTEEYgEfc7QXl1MLfKbAxkUiTr9IE3TyWmW6JQzzp0EgVEOaGKzSNuw8Zau6uWC8RVsK7mlA==";
+      };
+    };
     "vue-component-type-helpers-1.6.5" = {
       name = "vue-component-type-helpers";
       packageName = "vue-component-type-helpers";
@@ -58996,6 +59095,15 @@ let
         sha512 = "iGdlqtajmiqed8ptURKPJ/Olz0/mwripVZszg6tygfZSIL9kYFPJTNY6+Q6OjWGznl2L06vxG5HvNvAnWrnzbg==";
       };
     };
+    "vue-component-type-helpers-1.8.15" = {
+      name = "vue-component-type-helpers";
+      packageName = "vue-component-type-helpers";
+      version = "1.8.15";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/vue-component-type-helpers/-/vue-component-type-helpers-1.8.15.tgz";
+        sha512 = "RKiPRKW4BdwgmQ9vaNkHYKAThdTbgU4TOphVyyzqxRwsOJOoRIrb+vB49XLvs5CKPNrvxMXZMwPe5FyJCqFWyg==";
+      };
+    };
     "vue-eslint-parser-7.11.0" = {
       name = "vue-eslint-parser";
       packageName = "vue-eslint-parser";
@@ -61094,13 +61202,13 @@ let
         sha512 = "m46AKbrzKVzOzs/DZgVnG5H55N1sv1M8qZU3A8RIKbs3mrACDNeIOeilDymVb2HdmP8uwshOCF4uJ8uM9rCqJw==";
       };
     };
-    "zod-3.22.2" = {
+    "zod-3.22.3" = {
       name = "zod";
       packageName = "zod";
-      version = "3.22.2";
+      version = "3.22.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/zod/-/zod-3.22.2.tgz";
-        sha512 = "wvWkphh5WQsJbVk1tbx1l1Ly4yg+XecD+Mq280uBGt9wa5BKSWf4Mhp6GmrkPixhMxmabYY7RbzlwVP32pbGCg==";
+        url = "https://registry.npmjs.org/zod/-/zod-3.22.3.tgz";
+        sha512 = "EjIevzuJRiRPbVH4mGc8nApb/lVLKVpmUhAaR5R5doKGfAnGJ6Gr3CViAVjP+4FWSxCsybeWQdcgCtbX+7oZug==";
       };
     };
     "zod-to-json-schema-3.21.4" = {
@@ -61265,13 +61373,12 @@ in
       })
       sources."fs.realpath-1.0.0"
       sources."fsevents-2.3.3"
-      sources."function-bind-1.1.1"
       sources."gauge-4.0.4"
       sources."get-caller-file-2.0.5"
       sources."glob-7.2.3"
       sources."glob-parent-5.1.2"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."has-unicode-2.0.1"
       sources."hosted-git-info-6.1.1"
@@ -61655,7 +61762,7 @@ in
       sources."balanced-match-1.0.2"
       sources."brace-expansion-1.1.11"
       sources."browserslist-4.22.1"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."chalk-2.4.2"
       sources."color-convert-1.9.3"
       sources."color-name-1.1.3"
@@ -61663,7 +61770,7 @@ in
       sources."concat-map-0.0.1"
       sources."convert-source-map-2.0.0"
       sources."debug-4.3.4"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."escalade-3.1.1"
       sources."escape-string-regexp-1.0.5"
       sources."fs-readdir-recursive-1.1.0"
@@ -61813,14 +61920,13 @@ in
       sources."fast-deep-equal-3.1.3"
       sources."find-up-4.1.0"
       sources."fs-extra-11.1.1"
-      sources."function-bind-1.1.1"
       sources."get-caller-file-2.0.5"
       sources."get-stream-6.0.1"
       sources."git-raw-commits-2.0.11"
       sources."global-dirs-0.1.1"
       sources."graceful-fs-4.2.11"
       sources."hard-rejection-2.1.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."hosted-git-info-4.1.0"
       sources."human-signals-2.1.0"
@@ -61984,10 +62090,10 @@ in
   "@microsoft/rush" = nodeEnv.buildNodePackage {
     name = "_at_microsoft_slash_rush";
     packageName = "@microsoft/rush";
-    version = "5.107.4";
+    version = "5.108.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/@microsoft/rush/-/rush-5.107.4.tgz";
-      sha512 = "EyHUPDE3iXQvkyqkWdkzRqoT2D8EwLKAjIjy1zte4cihKgdq1RyI8p33EkidUiYQ5fBtcGAOTLyMWvMMRzBVAQ==";
+      url = "https://registry.npmjs.org/@microsoft/rush/-/rush-5.108.0.tgz";
+      sha512 = "ZVnWQm6WRYMwGU6ToW2WKLQOq11gJm1a1Eu7wzM9Ss9nZ5DFQLDP7FFLHEev6AncEqBhaPbsShcFYcKH/U6/Rw==";
     };
     dependencies = [
       (sources."@azure/abort-controller-1.1.0" // {
@@ -62088,7 +62194,7 @@ in
       sources."@jridgewell/set-array-1.1.2"
       sources."@jridgewell/sourcemap-codec-1.4.15"
       sources."@jridgewell/trace-mapping-0.3.19"
-      sources."@microsoft/rush-lib-5.107.4"
+      sources."@microsoft/rush-lib-5.108.0"
       sources."@nodelib/fs.scandir-2.1.5"
       sources."@nodelib/fs.stat-2.0.5"
       sources."@nodelib/fs.walk-1.2.8"
@@ -62124,14 +62230,14 @@ in
           sources."@pnpm/types-6.4.0"
         ];
       })
-      sources."@rushstack/heft-config-file-0.14.1"
-      (sources."@rushstack/node-core-library-3.60.1" // {
+      sources."@rushstack/heft-config-file-0.14.2"
+      (sources."@rushstack/node-core-library-3.61.0" // {
         dependencies = [
           sources."import-lazy-4.0.0"
         ];
       })
-      sources."@rushstack/package-deps-hash-4.1.5"
-      (sources."@rushstack/package-extractor-0.6.6" // {
+      sources."@rushstack/package-deps-hash-4.1.9"
+      (sources."@rushstack/package-extractor-0.6.10" // {
         dependencies = [
           sources."minimatch-3.0.8"
         ];
@@ -62141,12 +62247,12 @@ in
           sources."strip-json-comments-3.1.1"
         ];
       })
-      sources."@rushstack/rush-amazon-s3-build-cache-plugin-5.107.4"
-      sources."@rushstack/rush-azure-storage-build-cache-plugin-5.107.4"
-      sources."@rushstack/rush-http-build-cache-plugin-5.107.4"
-      sources."@rushstack/rush-sdk-5.107.4"
-      sources."@rushstack/stream-collator-4.1.6"
-      sources."@rushstack/terminal-0.7.5"
+      sources."@rushstack/rush-amazon-s3-build-cache-plugin-5.108.0"
+      sources."@rushstack/rush-azure-storage-build-cache-plugin-5.108.0"
+      sources."@rushstack/rush-http-build-cache-plugin-5.108.0"
+      sources."@rushstack/rush-sdk-5.108.0"
+      sources."@rushstack/stream-collator-4.1.10"
+      sources."@rushstack/terminal-0.7.9"
       (sources."@rushstack/ts-command-line-4.16.1" // {
         dependencies = [
           sources."argparse-1.0.10"
@@ -62159,7 +62265,7 @@ in
       sources."@types/lodash-4.14.199"
       sources."@types/minimatch-3.0.5"
       sources."@types/minimist-1.2.3"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/node-fetch-2.6.2"
       sources."@types/normalize-package-data-2.4.2"
       sources."@types/parse-json-4.0.0"
@@ -62329,7 +62435,6 @@ in
       })
       sources."fs-minipass-2.1.0"
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       sources."get-caller-file-2.0.5"
       sources."get-stream-6.0.1"
       sources."git-repo-info-2.1.1"
@@ -62361,7 +62466,7 @@ in
       })
       sources."graceful-fs-4.2.11"
       sources."hard-rejection-2.1.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-3.0.0"
       sources."has-yarn-2.1.0"
       (sources."highlight-es-1.0.3" // {
@@ -62872,7 +62977,7 @@ in
       sources."@types/archiver-5.3.2"
       sources."@types/cli-progress-3.11.3"
       sources."@types/http-cache-semantics-4.0.2"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/prop-types-15.7.8"
       sources."@types/react-18.2.24"
       sources."@types/readdir-glob-1.1.2"
@@ -62932,7 +63037,7 @@ in
         ];
       })
       sources."change-case-4.1.2"
-      sources."ci-info-3.8.0"
+      sources."ci-info-3.9.0"
       sources."clean-stack-3.0.1"
       sources."cli-boxes-3.0.0"
       sources."cli-cursor-4.0.0"
@@ -63045,7 +63150,6 @@ in
       sources."fs-constants-1.0.0"
       sources."fs-extra-9.1.0"
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       sources."fuzzy-0.1.3"
       sources."get-package-type-0.1.0"
       sources."get-port-please-3.0.1"
@@ -63080,7 +63184,7 @@ in
           sources."form-data-3.0.1"
         ];
       })
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."header-case-2.0.4"
       sources."http-cache-semantics-4.1.1"
@@ -63253,7 +63357,7 @@ in
       sources."quick-lru-5.1.1"
       sources."rc-1.2.8"
       sources."react-18.2.0"
-      (sources."react-devtools-core-4.28.0" // {
+      (sources."react-devtools-core-4.28.4" // {
         dependencies = [
           sources."utf-8-validate-5.0.10"
           sources."ws-7.5.9"
@@ -63424,7 +63528,7 @@ in
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."acorn-8.10.0"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -63456,10 +63560,9 @@ in
       sources."fill-range-7.0.1"
       sources."fs.realpath-1.0.0"
       sources."fsevents-2.3.3"
-      sources."function-bind-1.1.1"
       sources."glob-7.1.6"
       sources."glob-parent-6.0.2"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."inflight-1.0.6"
       sources."inherits-2.0.4"
       sources."is-binary-path-2.1.0"
@@ -63558,7 +63661,7 @@ in
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."acorn-8.10.0"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -63590,10 +63693,9 @@ in
       sources."fill-range-7.0.1"
       sources."fs.realpath-1.0.0"
       sources."fsevents-2.3.3"
-      sources."function-bind-1.1.1"
       sources."glob-7.1.6"
       sources."glob-parent-6.0.2"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."inflight-1.0.6"
       sources."inherits-2.0.4"
       sources."is-binary-path-2.1.0"
@@ -63711,7 +63813,7 @@ in
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."acorn-8.10.0"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -63743,10 +63845,9 @@ in
       sources."fill-range-7.0.1"
       sources."fs.realpath-1.0.0"
       sources."fsevents-2.3.3"
-      sources."function-bind-1.1.1"
       sources."glob-7.1.6"
       sources."glob-parent-6.0.2"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."inflight-1.0.6"
       sources."inherits-2.0.4"
       sources."is-binary-path-2.1.0"
@@ -63845,7 +63946,7 @@ in
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."acorn-8.10.0"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -63877,10 +63978,9 @@ in
       sources."fill-range-7.0.1"
       sources."fs.realpath-1.0.0"
       sources."fsevents-2.3.3"
-      sources."function-bind-1.1.1"
       sources."glob-7.1.6"
       sources."glob-parent-6.0.2"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."inflight-1.0.6"
       sources."inherits-2.0.4"
       sources."is-binary-path-2.1.0"
@@ -64069,7 +64169,7 @@ in
       sources."@smithy/eventstream-serde-config-resolver-2.0.10"
       sources."@smithy/eventstream-serde-node-2.0.10"
       sources."@smithy/eventstream-serde-universal-2.0.10"
-      sources."@smithy/fetch-http-handler-2.2.0"
+      sources."@smithy/fetch-http-handler-2.2.1"
       sources."@smithy/hash-blob-browser-2.0.10"
       sources."@smithy/hash-node-2.0.10"
       sources."@smithy/hash-stream-node-2.0.10"
@@ -64090,7 +64190,7 @@ in
       sources."@smithy/service-error-classification-2.0.3"
       sources."@smithy/shared-ini-file-loader-2.0.12"
       sources."@smithy/signature-v4-2.0.10"
-      sources."@smithy/smithy-client-2.1.8"
+      sources."@smithy/smithy-client-2.1.9"
       sources."@smithy/types-2.3.4"
       sources."@smithy/url-parser-2.0.10"
       sources."@smithy/util-base64-2.0.0"
@@ -64098,12 +64198,12 @@ in
       sources."@smithy/util-body-length-node-2.1.0"
       sources."@smithy/util-buffer-from-2.0.0"
       sources."@smithy/util-config-provider-2.0.0"
-      sources."@smithy/util-defaults-mode-browser-2.0.12"
-      sources."@smithy/util-defaults-mode-node-2.0.14"
+      sources."@smithy/util-defaults-mode-browser-2.0.13"
+      sources."@smithy/util-defaults-mode-node-2.0.15"
       sources."@smithy/util-hex-encoding-2.0.0"
       sources."@smithy/util-middleware-2.0.3"
       sources."@smithy/util-retry-2.0.3"
-      sources."@smithy/util-stream-2.0.13"
+      sources."@smithy/util-stream-2.0.14"
       sources."@smithy/util-uri-escape-2.0.0"
       sources."@smithy/util-utf8-2.0.0"
       sources."@smithy/util-waiter-2.0.10"
@@ -64111,7 +64211,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.2"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/responselike-1.0.1"
       sources."@types/ws-8.5.6"
       sources."accepts-1.3.8"
@@ -64258,7 +64358,7 @@ in
           sources."cookie-signature-1.2.1"
         ];
       })
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."has-property-descriptors-1.0.0"
       sources."has-proto-1.0.1"
@@ -64516,7 +64616,7 @@ in
       sources."estree-walker-2.0.2"
       sources."function-bind-1.1.1"
       sources."get-intrinsic-1.2.1"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
       sources."has-tostringtag-1.0.0"
@@ -64834,7 +64934,7 @@ in
       })
       sources."@types/long-4.0.2"
       sources."@types/mime-3.0.2"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/normalize-package-data-2.4.2"
       sources."@types/qs-6.9.8"
       sources."@types/range-parser-1.2.5"
@@ -64943,7 +65043,7 @@ in
       })
       sources."call-bind-1.0.2"
       sources."camelcase-6.3.0"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."caw-2.0.1"
       sources."chalk-4.1.2"
       sources."chardet-0.7.0"
@@ -65053,7 +65153,7 @@ in
       sources."easy-stack-1.0.1"
       sources."ee-first-1.1.1"
       sources."ejs-3.1.9"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."emoji-regex-8.0.0"
       sources."encodeurl-1.0.2"
       sources."encoding-0.1.13"
@@ -65209,7 +65309,7 @@ in
       sources."graphql-tag-2.12.6"
       sources."graphql-type-json-0.3.2"
       sources."growly-1.3.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbol-support-x-1.4.2"
@@ -65281,7 +65381,7 @@ in
         ];
       })
       sources."javascript-stringify-2.1.0"
-      sources."joi-17.10.2"
+      sources."joi-17.11.0"
       sources."js-message-1.0.7"
       sources."js-tokens-4.0.0"
       sources."js-yaml-4.1.0"
@@ -65746,6 +65846,123 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  "@vue/language-server" = nodeEnv.buildNodePackage {
+    name = "_at_vue_slash_language-server";
+    packageName = "@vue/language-server";
+    version = "1.8.15";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/@vue/language-server/-/language-server-1.8.15.tgz";
+      sha512 = "5tysnIMy8qfiMxnS7CAyZAWD8cuapt8zaB8iGsLE+Jma1+L61X5qcIxWOUNBA0428QTwNdqEOOzdqoU/prlORw==";
+    };
+    dependencies = [
+      sources."@babel/parser-7.23.0"
+      sources."@emmetio/abbreviation-2.3.3"
+      sources."@emmetio/css-abbreviation-2.1.8"
+      sources."@emmetio/scanner-1.0.4"
+      sources."@johnsoncodehk/pug-beautify-0.2.2"
+      sources."@volar/language-core-1.10.1"
+      sources."@volar/language-server-1.10.1"
+      sources."@volar/language-service-1.10.1"
+      sources."@volar/source-map-1.10.1"
+      sources."@volar/typescript-1.10.1"
+      (sources."@vscode/emmet-helper-2.9.2" // {
+        dependencies = [
+          sources."vscode-uri-2.1.2"
+        ];
+      })
+      sources."@vscode/l10n-0.0.11"
+      sources."@vue/compiler-core-3.3.4"
+      sources."@vue/compiler-dom-3.3.4"
+      sources."@vue/language-core-1.8.15"
+      sources."@vue/language-service-1.8.15"
+      sources."@vue/reactivity-3.3.4"
+      sources."@vue/shared-3.3.4"
+      sources."acorn-7.4.1"
+      sources."balanced-match-1.0.2"
+      sources."brace-expansion-2.0.1"
+      sources."call-bind-1.0.2"
+      sources."character-parser-2.2.0"
+      sources."de-indent-1.0.2"
+      sources."emmet-2.4.6"
+      sources."estree-walker-2.0.2"
+      sources."function-bind-1.1.1"
+      sources."get-intrinsic-1.2.1"
+      sources."has-1.0.4"
+      sources."has-proto-1.0.1"
+      sources."has-symbols-1.0.3"
+      sources."has-tostringtag-1.0.0"
+      sources."he-1.2.0"
+      sources."is-expression-4.0.0"
+      sources."is-regex-1.1.4"
+      sources."jsonc-parser-2.3.1"
+      sources."lru-cache-6.0.0"
+      sources."minimatch-9.0.3"
+      sources."muggle-string-0.3.1"
+      sources."object-assign-4.1.1"
+      sources."pug-error-2.0.0"
+      sources."pug-lexer-5.0.1"
+      sources."pug-parser-6.0.0"
+      sources."request-light-0.7.0"
+      sources."semver-7.5.4"
+      sources."source-map-js-1.0.2"
+      sources."token-stream-1.0.0"
+      sources."typesafe-path-0.2.2"
+      sources."typescript-5.2.2"
+      sources."typescript-auto-import-cache-0.3.0"
+      sources."volar-service-css-0.0.13"
+      sources."volar-service-emmet-0.0.13"
+      sources."volar-service-html-0.0.13"
+      sources."volar-service-json-0.0.13"
+      sources."volar-service-pug-0.0.13"
+      sources."volar-service-pug-beautify-0.0.13"
+      sources."volar-service-typescript-0.0.13"
+      sources."volar-service-typescript-twoslash-queries-0.0.13"
+      (sources."vscode-css-languageservice-6.2.9" // {
+        dependencies = [
+          sources."@vscode/l10n-0.0.16"
+        ];
+      })
+      (sources."vscode-html-languageservice-5.1.0" // {
+        dependencies = [
+          sources."@vscode/l10n-0.0.16"
+        ];
+      })
+      (sources."vscode-json-languageservice-5.3.6" // {
+        dependencies = [
+          sources."@vscode/l10n-0.0.16"
+          sources."jsonc-parser-3.2.0"
+        ];
+      })
+      sources."vscode-jsonrpc-8.1.0"
+      (sources."vscode-languageserver-8.1.0" // {
+        dependencies = [
+          sources."vscode-languageserver-protocol-3.17.3"
+        ];
+      })
+      (sources."vscode-languageserver-protocol-3.17.5" // {
+        dependencies = [
+          sources."vscode-jsonrpc-8.2.0"
+          sources."vscode-languageserver-types-3.17.5"
+        ];
+      })
+      sources."vscode-languageserver-textdocument-1.0.11"
+      sources."vscode-languageserver-types-3.17.3"
+      sources."vscode-nls-5.2.0"
+      sources."vscode-uri-3.0.7"
+      sources."vue-component-meta-1.8.15"
+      sources."vue-component-type-helpers-1.8.15"
+      sources."vue-template-compiler-2.7.14"
+      sources."yallist-4.0.0"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      homepage = "https://github.com/vuejs/language-tools#readme";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   "@webassemblyjs/cli-1.11.1" = nodeEnv.buildNodePackage {
     name = "_at_webassemblyjs_slash_cli";
     packageName = "@webassemblyjs/cli";
@@ -65988,7 +66205,7 @@ in
       sources."@types/minimist-1.2.3"
       sources."@types/ms-0.7.32"
       sources."@types/nlcst-1.0.2"
-      sources."@types/node-18.18.1"
+      sources."@types/node-18.18.3"
       sources."@types/normalize-package-data-2.4.2"
       sources."@types/supports-color-8.1.1"
       sources."@types/unist-2.0.8"
@@ -66031,7 +66248,7 @@ in
       sources."character-entities-html4-2.1.0"
       sources."character-entities-legacy-3.0.0"
       sources."character-reference-invalid-2.0.1"
-      sources."ci-info-3.8.0"
+      sources."ci-info-3.9.0"
       sources."cli-boxes-3.0.0"
       sources."color-convert-1.9.3"
       sources."color-name-1.1.3"
@@ -66093,7 +66310,6 @@ in
       sources."format-0.2.2"
       sources."from-0.1.7"
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       sources."get-stream-6.0.1"
       sources."git-diff-tree-1.1.0"
       sources."git-spawned-stream-1.0.1"
@@ -66106,7 +66322,7 @@ in
       sources."got-12.6.1"
       sources."graceful-fs-4.2.11"
       sources."hard-rejection-2.1.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-3.0.0"
       sources."has-yarn-3.0.0"
       sources."hast-util-embedded-2.0.1"
@@ -66544,8 +66760,8 @@ in
     };
     dependencies = [
       sources."browserslist-4.22.1"
-      sources."caniuse-lite-1.0.30001542"
-      sources."electron-to-chromium-1.4.538"
+      sources."caniuse-lite-1.0.30001543"
+      sources."electron-to-chromium-1.4.540"
       sources."escalade-3.1.1"
       sources."fraction.js-4.3.6"
       sources."nanoid-3.3.6"
@@ -66743,7 +66959,6 @@ in
       sources."fill-range-7.0.1"
       sources."find-up-4.1.0"
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       sources."get-stream-4.1.0"
       sources."git-clone-0.1.0"
       sources."github-slugger-1.5.0"
@@ -66755,7 +66970,7 @@ in
       sources."got-9.6.0"
       sources."graceful-fs-4.2.11"
       sources."hard-rejection-2.1.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."hosted-git-info-4.1.0"
       sources."http-cache-semantics-4.1.1"
@@ -67161,11 +67376,10 @@ in
         ];
       })
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       sources."get-stdin-4.0.1"
       sources."glob-6.0.4"
       sources."graceful-fs-3.0.12"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."hosted-git-info-2.8.9"
       sources."indent-string-2.1.0"
       sources."inflight-1.0.6"
@@ -67353,7 +67567,7 @@ in
       sources."get-intrinsic-1.2.1"
       sources."glob-7.2.3"
       sources."gopd-1.0.1"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-property-descriptors-1.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -67489,7 +67703,7 @@ in
       sources."@socket.io/component-emitter-3.1.0"
       sources."@types/cookie-0.4.1"
       sources."@types/cors-2.8.14"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."accepts-1.3.8"
       sources."ansi-regex-5.0.1"
       sources."ansi-styles-4.3.0"
@@ -67678,10 +67892,10 @@ in
   cdk8s-cli = nodeEnv.buildNodePackage {
     name = "cdk8s-cli";
     packageName = "cdk8s-cli";
-    version = "2.118.1";
+    version = "2.121.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/cdk8s-cli/-/cdk8s-cli-2.118.1.tgz";
-      sha512 = "mq/NLHlcbyi9f2878LmozgDCnOo3Bo5XOOwkCNElzRnL2Qc7p5kNm71q/KJJk6Lt6Wnzofq5418MPmZPjbMgKw==";
+      url = "https://registry.npmjs.org/cdk8s-cli/-/cdk8s-cli-2.121.0.tgz";
+      sha512 = "XEKBHAOGSBlQkVoqzof/z1OyzQZJbSjy5UNwNDb8jH0DiIaawHMLl8w8v9KSZ555jKE678ePLnDLDbbsKYVGlw==";
     };
     dependencies = [
       sources."@colors/colors-1.5.0"
@@ -67703,7 +67917,7 @@ in
       sources."@octokit/request-error-2.1.0"
       sources."@octokit/rest-18.12.0"
       sources."@octokit/types-6.41.0"
-      sources."@types/node-16.18.55"
+      sources."@types/node-16.18.57"
       sources."@types/triple-beam-1.3.3"
       sources."@xmldom/xmldom-0.8.10"
       sources."aggregate-error-3.1.0"
@@ -67737,8 +67951,8 @@ in
       sources."buffer-5.7.1"
       sources."camelcase-6.3.0"
       sources."case-1.6.3"
-      sources."cdk8s-2.66.1"
-      sources."cdk8s-plus-25-2.22.24"
+      sources."cdk8s-2.66.3"
+      sources."cdk8s-plus-25-2.22.26"
       sources."chalk-4.1.2"
       sources."chardet-0.7.0"
       sources."clean-stack-2.2.0"
@@ -67786,7 +68000,7 @@ in
       sources."dotenv-16.3.1"
       (sources."downlevel-dts-0.11.0" // {
         dependencies = [
-          sources."typescript-5.3.0-dev.20231002"
+          sources."typescript-5.3.0-dev.20231004"
         ];
       })
       sources."emoji-regex-8.0.0"
@@ -67822,7 +68036,6 @@ in
         ];
       })
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       sources."get-caller-file-2.0.5"
       sources."glob-7.2.3"
       sources."glob-parent-5.1.2"
@@ -67830,7 +68043,7 @@ in
       sources."graceful-fs-4.2.11"
       sources."graphql-16.8.1"
       sources."graphql-tag-2.12.6"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."iconv-lite-0.6.3"
       sources."ieee754-1.2.1"
@@ -68041,10 +68254,10 @@ in
   cdktf-cli = nodeEnv.buildNodePackage {
     name = "cdktf-cli";
     packageName = "cdktf-cli";
-    version = "0.18.0";
+    version = "0.18.1";
     src = fetchurl {
-      url = "https://registry.npmjs.org/cdktf-cli/-/cdktf-cli-0.18.0.tgz";
-      sha512 = "MDXJScjMuBzhNYbRgJCWldL7AJ4T7InWPUGz6LKsX+vfCZqzMwoMXGswA40Uvxd4KGX/PhRRsw6s2jQ4dTatYw==";
+      url = "https://registry.npmjs.org/cdktf-cli/-/cdktf-cli-0.18.1.tgz";
+      sha512 = "SkdH7oxXgsSfhVA8ooLfH7T0KvGd9yU7k4V4m68nR53AMtVb0vsAmoXPafhahVYH+yYaxAYNg/uMXqXr+5qlXA==";
     };
     dependencies = [
       (sources."@babel/code-frame-7.22.13" // {
@@ -68075,82 +68288,92 @@ in
       sources."@babel/parser-7.23.0"
       sources."@babel/template-7.22.15"
       sources."@babel/types-7.23.0"
-      sources."@cdktf/cli-core-0.18.0"
-      sources."@cdktf/commons-0.18.0"
-      (sources."@cdktf/hcl2cdk-0.18.0" // {
+      sources."@cdktf/cli-core-0.18.1"
+      (sources."@cdktf/commons-0.18.1" // {
+        dependencies = [
+          sources."@sentry/node-7.73.0"
+          sources."fs-extra-11.1.1"
+          sources."uuid-9.0.1"
+        ];
+      })
+      (sources."@cdktf/hcl2cdk-0.18.1" // {
         dependencies = [
           sources."brace-expansion-2.0.1"
           sources."camelcase-6.3.0"
           sources."glob-10.3.10"
           sources."minimatch-9.0.3"
-          sources."zod-3.22.2"
+          sources."zod-3.22.3"
         ];
       })
-      (sources."@cdktf/hcl2json-0.18.0" // {
+      (sources."@cdktf/hcl2json-0.18.1" // {
         dependencies = [
           sources."fs-extra-11.1.1"
-          sources."jsonfile-6.1.0"
-          sources."universalify-2.0.0"
         ];
       })
       sources."@cdktf/node-pty-prebuilt-multiarch-0.10.1-pre.10"
-      (sources."@cdktf/provider-generator-0.18.0" // {
+      (sources."@cdktf/provider-generator-0.18.1" // {
         dependencies = [
           sources."@types/node-16.18.23"
         ];
       })
-      (sources."@inquirer/checkbox-1.3.12" // {
+      (sources."@cdktf/provider-schema-0.18.1" // {
+        dependencies = [
+          sources."fs-extra-11.1.1"
+        ];
+      })
+      (sources."@inquirer/checkbox-1.4.0" // {
         dependencies = [
-          sources."@inquirer/core-5.0.1"
+          sources."@inquirer/core-5.1.0"
           sources."cli-spinners-2.9.1"
           sources."signal-exit-4.1.0"
         ];
       })
-      (sources."@inquirer/confirm-2.0.13" // {
+      (sources."@inquirer/confirm-2.0.14" // {
         dependencies = [
-          sources."@inquirer/core-5.0.1"
+          sources."@inquirer/core-5.1.0"
           sources."cli-spinners-2.9.1"
           sources."signal-exit-4.1.0"
         ];
       })
       (sources."@inquirer/core-2.3.1" // {
         dependencies = [
+          sources."@types/mute-stream-0.0.1"
           sources."cli-spinners-2.9.1"
         ];
       })
-      (sources."@inquirer/editor-1.2.11" // {
+      (sources."@inquirer/editor-1.2.12" // {
         dependencies = [
-          sources."@inquirer/core-5.0.1"
+          sources."@inquirer/core-5.1.0"
           sources."cli-spinners-2.9.1"
           sources."signal-exit-4.1.0"
         ];
       })
-      (sources."@inquirer/expand-1.1.12" // {
+      (sources."@inquirer/expand-1.1.13" // {
         dependencies = [
-          sources."@inquirer/core-5.0.1"
+          sources."@inquirer/core-5.1.0"
           sources."cli-spinners-2.9.1"
           sources."signal-exit-4.1.0"
         ];
       })
-      (sources."@inquirer/input-1.2.12" // {
+      (sources."@inquirer/input-1.2.13" // {
         dependencies = [
-          sources."@inquirer/core-5.0.1"
+          sources."@inquirer/core-5.1.0"
           sources."cli-spinners-2.9.1"
           sources."signal-exit-4.1.0"
         ];
       })
-      sources."@inquirer/password-1.1.12"
+      sources."@inquirer/password-1.1.13"
       sources."@inquirer/prompts-2.3.1"
-      (sources."@inquirer/rawlist-1.2.12" // {
+      (sources."@inquirer/rawlist-1.2.13" // {
         dependencies = [
-          sources."@inquirer/core-5.0.1"
+          sources."@inquirer/core-5.1.0"
           sources."cli-spinners-2.9.1"
           sources."signal-exit-4.1.0"
         ];
       })
-      (sources."@inquirer/select-1.2.12" // {
+      (sources."@inquirer/select-1.3.0" // {
         dependencies = [
-          sources."@inquirer/core-5.0.1"
+          sources."@inquirer/core-5.1.0"
           sources."cli-spinners-2.9.1"
           sources."signal-exit-4.1.0"
         ];
@@ -68176,15 +68399,34 @@ in
       sources."@nodelib/fs.scandir-2.1.5"
       sources."@nodelib/fs.stat-2.0.5"
       sources."@nodelib/fs.walk-1.2.8"
-      sources."@npmcli/ci-detect-1.4.0"
-      sources."@sentry/core-6.19.7"
-      sources."@sentry/hub-6.19.7"
-      sources."@sentry/minimal-6.19.7"
-      sources."@sentry/node-6.19.7"
-      sources."@sentry/types-6.19.7"
-      sources."@sentry/utils-6.19.7"
-      sources."@types/mute-stream-0.0.1"
-      sources."@types/node-20.8.0"
+      sources."@sentry-internal/tracing-7.73.0"
+      sources."@sentry/core-7.73.0"
+      (sources."@sentry/hub-6.19.7" // {
+        dependencies = [
+          sources."@sentry/types-6.19.7"
+          sources."@sentry/utils-6.19.7"
+          sources."tslib-1.14.1"
+        ];
+      })
+      (sources."@sentry/minimal-6.19.7" // {
+        dependencies = [
+          sources."@sentry/types-6.19.7"
+          sources."tslib-1.14.1"
+        ];
+      })
+      (sources."@sentry/node-6.19.7" // {
+        dependencies = [
+          sources."@sentry/core-6.19.7"
+          sources."@sentry/types-6.19.7"
+          sources."@sentry/utils-6.19.7"
+          sources."cookie-0.4.2"
+          sources."tslib-1.14.1"
+        ];
+      })
+      sources."@sentry/types-7.73.0"
+      sources."@sentry/utils-7.73.0"
+      sources."@types/mute-stream-0.0.2"
+      sources."@types/node-20.8.2"
       sources."@types/prop-types-15.7.8"
       sources."@types/react-18.2.24"
       sources."@types/scheduler-0.16.4"
@@ -68230,12 +68472,12 @@ in
       sources."call-bind-1.0.2"
       sources."camelcase-5.3.1"
       sources."case-1.6.3"
-      sources."cdktf-0.18.0"
+      sources."cdktf-0.18.1"
       sources."chalk-4.1.2"
       sources."chardet-0.7.0"
       sources."chokidar-3.5.3"
       sources."chownr-1.1.4"
-      sources."ci-info-2.0.0"
+      sources."ci-info-3.9.0"
       sources."cli-boxes-2.2.1"
       sources."cli-cursor-3.1.0"
       sources."cli-spinners-2.7.0"
@@ -68253,8 +68495,6 @@ in
           sources."camelcase-6.3.0"
           sources."decamelize-5.0.1"
           sources."fs-extra-10.1.0"
-          sources."jsonfile-6.1.0"
-          sources."universalify-2.0.0"
         ];
       })
       sources."color-convert-2.0.1"
@@ -68264,7 +68504,7 @@ in
       sources."concat-map-0.0.1"
       sources."constructs-10.2.70"
       sources."convert-to-spaces-1.0.2"
-      sources."cookie-0.4.2"
+      sources."cookie-0.5.0"
       sources."core-util-is-1.0.3"
       sources."crc-32-1.2.2"
       sources."crc32-stream-4.0.3"
@@ -68290,7 +68530,7 @@ in
       sources."detect-port-1.5.1"
       (sources."downlevel-dts-0.11.0" // {
         dependencies = [
-          sources."typescript-5.3.0-dev.20231002"
+          sources."typescript-5.3.0-dev.20231004"
         ];
       })
       sources."eastasianwidth-0.2.0"
@@ -68338,7 +68578,12 @@ in
         ];
       })
       sources."fs-constants-1.0.0"
-      sources."fs-extra-8.1.0"
+      (sources."fs-extra-8.1.0" // {
+        dependencies = [
+          sources."jsonfile-4.0.0"
+          sources."universalify-0.1.2"
+        ];
+      })
       sources."fs.realpath-1.0.0"
       sources."fsevents-2.3.3"
       sources."function-bind-1.1.1"
@@ -68357,7 +68602,7 @@ in
       sources."graceful-fs-4.2.11"
       sources."graphology-0.25.4"
       sources."graphology-types-0.24.7"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-bigints-1.0.2"
       sources."has-flag-4.0.0"
       sources."has-property-descriptors-1.0.0"
@@ -68390,7 +68635,11 @@ in
       sources."is-binary-path-2.1.0"
       sources."is-boolean-object-1.1.2"
       sources."is-callable-1.2.7"
-      sources."is-ci-2.0.0"
+      (sources."is-ci-2.0.0" // {
+        dependencies = [
+          sources."ci-info-2.0.0"
+        ];
+      })
       sources."is-core-module-2.13.0"
       sources."is-date-object-1.0.5"
       sources."is-docker-2.2.1"
@@ -68430,9 +68679,7 @@ in
           sources."fs-extra-10.1.0"
           sources."jsii-1.89.0"
           sources."jsii-rosetta-1.89.0"
-          sources."jsonfile-6.1.0"
           sources."typescript-3.9.10"
-          sources."universalify-2.0.0"
           sources."wrap-ansi-7.0.0"
           sources."yargs-16.2.0"
           sources."yargs-parser-20.2.9"
@@ -68443,8 +68690,6 @@ in
           sources."@jsii/check-node-1.89.0"
           sources."cliui-7.0.4"
           sources."fs-extra-10.1.0"
-          sources."jsonfile-6.1.0"
-          sources."universalify-2.0.0"
           sources."wrap-ansi-7.0.0"
           sources."yargs-16.2.0"
           sources."yargs-parser-20.2.9"
@@ -68463,8 +68708,6 @@ in
               sources."yargs-17.7.2"
             ];
           })
-          sources."jsonfile-6.1.0"
-          sources."universalify-2.0.0"
           (sources."yargs-15.4.1" // {
             dependencies = [
               sources."cliui-6.0.0"
@@ -68475,7 +68718,7 @@ in
         ];
       })
       sources."json-schema-traverse-1.0.0"
-      sources."jsonfile-4.0.0"
+      sources."jsonfile-6.1.0"
       (sources."lazystream-1.0.1" // {
         dependencies = [
           sources."readable-stream-2.3.8"
@@ -68565,7 +68808,7 @@ in
       sources."queue-microtask-1.2.3"
       sources."rc-1.2.8"
       sources."react-18.2.0"
-      sources."react-devtools-core-4.28.0"
+      sources."react-devtools-core-4.28.4"
       (sources."react-reconciler-0.26.2" // {
         dependencies = [
           sources."react-17.0.2"
@@ -68632,11 +68875,11 @@ in
       sources."to-fast-properties-2.0.0"
       sources."to-regex-range-5.0.1"
       sources."tr46-0.0.3"
-      sources."tslib-1.14.1"
+      sources."tslib-2.6.2"
       sources."tunnel-agent-0.6.0"
       sources."type-fest-0.12.0"
       sources."typescript-5.1.6"
-      sources."universalify-0.1.2"
+      sources."universalify-2.0.0"
       sources."uri-js-4.4.1"
       sources."utf-8-validate-5.0.10"
       sources."util-deprecate-1.0.2"
@@ -68715,11 +68958,10 @@ in
       sources."escape-string-regexp-1.0.5"
       sources."execa-5.1.1"
       sources."find-up-5.0.0"
-      sources."function-bind-1.1.1"
       sources."get-stdin-9.0.0"
       sources."get-stream-6.0.1"
       sources."hard-rejection-2.1.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-3.0.0"
       sources."hosted-git-info-4.1.0"
       sources."human-signals-2.1.0"
@@ -69336,7 +69578,7 @@ in
       sources."globalthis-1.0.3"
       sources."gopd-1.0.1"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-bigints-1.0.2"
       sources."has-property-descriptors-1.0.0"
       sources."has-proto-1.0.1"
@@ -69537,7 +69779,7 @@ in
     };
     dependencies = [
       sources."fsevents-2.3.3"
-      sources."pyright-1.1.329"
+      sources."pyright-1.1.330"
     ];
     buildInputs = globalBuildInputs;
     meta = {
@@ -69947,7 +70189,7 @@ in
       sources."callsites-3.1.0"
       sources."camelcase-5.3.1"
       sources."camelcase-keys-6.2.2"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       (sources."chalk-4.1.2" // {
         dependencies = [
           sources."ansi-styles-4.3.0"
@@ -69984,7 +70226,7 @@ in
       sources."domelementtype-1.3.1"
       sources."domhandler-2.4.2"
       sources."domutils-1.7.0"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."emoji-regex-8.0.0"
       sources."entities-1.1.2"
       sources."error-ex-1.3.2"
@@ -70003,7 +70245,6 @@ in
       sources."flat-cache-3.1.0"
       sources."flatted-3.2.9"
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       sources."gensync-1.0.0-beta.2"
       sources."get-stdin-8.0.0"
       sources."glob-7.2.3"
@@ -70015,7 +70256,7 @@ in
       sources."globjoin-0.1.4"
       sources."gonzales-pe-4.3.0"
       sources."hard-rejection-2.1.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-3.0.0"
       (sources."hosted-git-info-4.1.0" // {
         dependencies = [
@@ -70356,9 +70597,8 @@ in
       sources."escape-string-regexp-1.0.5"
       sources."esprima-4.0.1"
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       sources."glob-7.2.3"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-3.0.0"
       sources."inflight-1.0.6"
       sources."inherits-2.0.4"
@@ -70564,7 +70804,7 @@ in
       sources."glob-7.2.3"
       sources."glob-parent-5.1.2"
       sources."globals-13.22.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-3.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -71077,11 +71317,10 @@ in
       sources."error-ex-1.3.2"
       sources."escape-string-regexp-1.0.5"
       sources."find-up-6.3.0"
-      sources."function-bind-1.1.1"
       sources."git-raw-commits-4.0.0"
       sources."git-semver-tags-7.0.1"
       sources."handlebars-4.7.8"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-3.0.0"
       sources."hosted-git-info-7.0.1"
       sources."is-arrayish-0.2.1"
@@ -71223,7 +71462,7 @@ in
       sources."@cycle/run-3.4.0"
       sources."@cycle/time-0.10.1"
       sources."@types/cookiejar-2.1.2"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/superagent-3.8.2"
       sources."ansi-escapes-3.2.0"
       sources."ansi-regex-2.1.1"
@@ -71280,7 +71519,7 @@ in
       sources."get-intrinsic-1.2.1"
       sources."globalthis-1.0.3"
       sources."gopd-1.0.1"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-ansi-2.0.0"
       sources."has-flag-3.0.0"
       sources."has-property-descriptors-1.0.0"
@@ -71884,7 +72123,7 @@ in
           sources."@oclif/core-2.15.0"
         ];
       })
-      (sources."@oclif/plugin-not-found-2.4.2" // {
+      (sources."@oclif/plugin-not-found-2.4.3" // {
         dependencies = [
           sources."@oclif/core-2.15.0"
         ];
@@ -71910,7 +72149,7 @@ in
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
       sources."@types/cli-progress-3.11.3"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."acorn-8.10.0"
       sources."acorn-walk-8.2.0"
       sources."ansi-escapes-4.3.2"
@@ -72164,7 +72403,7 @@ in
       sources."gopd-1.0.1"
       sources."har-schema-2.0.0"
       sources."har-validator-5.1.5"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
       sources."has-tostringtag-1.0.0"
@@ -72334,7 +72573,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.2"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/responselike-1.0.1"
       sources."@types/yauzl-2.10.1"
       sources."@xmldom/xmldom-0.8.10"
@@ -72526,7 +72765,7 @@ in
       sources."gopd-1.0.1"
       sources."got-11.8.6"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."has-property-descriptors-1.0.0"
       sources."has-proto-1.0.1"
@@ -72903,7 +73142,7 @@ in
       sources."@expo/config-types-49.0.0"
       (sources."@expo/eas-build-job-1.0.43" // {
         dependencies = [
-          sources."joi-17.10.2"
+          sources."joi-17.11.0"
           sources."semver-7.5.4"
         ];
       })
@@ -72912,7 +73151,7 @@ in
           sources."@babel/code-frame-7.18.6"
           (sources."@expo/eas-build-job-1.0.39" // {
             dependencies = [
-              sources."joi-17.10.2"
+              sources."joi-17.11.0"
               sources."semver-7.5.4"
             ];
           })
@@ -72978,7 +73217,7 @@ in
           sources."@expo/spawn-async-1.7.2"
           sources."cross-spawn-7.0.3"
           sources."fs-extra-11.1.1"
-          sources."joi-17.10.2"
+          sources."joi-17.11.0"
           sources."path-key-3.1.1"
           sources."shebang-command-2.0.0"
           sources."shebang-regex-3.0.0"
@@ -73023,7 +73262,7 @@ in
       sources."@sideway/formula-3.0.1"
       sources."@sideway/pinpoint-2.0.0"
       sources."@types/bunyan-1.8.9"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@urql/core-4.0.11"
       sources."@urql/exchange-retry-1.2.0"
       sources."@xmldom/xmldom-0.8.10"
@@ -73507,7 +73746,7 @@ in
       sources."callsites-3.1.0"
       sources."camelcase-5.3.1"
       sources."camelcase-keys-6.2.2"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."chalk-2.4.2"
       sources."ci-info-2.0.0"
       sources."cli-boxes-2.2.1"
@@ -73537,7 +73776,7 @@ in
         ];
       })
       sources."dot-prop-5.3.0"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."emoji-regex-8.0.0"
       sources."emojilib-2.4.0"
       sources."end-of-stream-1.4.4"
@@ -73551,13 +73790,12 @@ in
       sources."find-cache-dir-3.3.2"
       sources."find-up-3.0.0"
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       sources."gensync-1.0.0-beta.2"
       sources."get-stream-4.1.0"
       sources."glob-7.2.3"
       sources."globals-11.12.0"
       sources."hard-rejection-2.1.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-3.0.0"
       sources."hosted-git-info-2.8.9"
       sources."import-jsx-4.0.1"
@@ -73663,7 +73901,7 @@ in
       sources."punycode-2.3.0"
       sources."quick-lru-4.0.1"
       sources."react-16.14.0"
-      sources."react-devtools-core-4.28.0"
+      sources."react-devtools-core-4.28.4"
       sources."react-is-16.13.1"
       (sources."react-reconciler-0.26.2" // {
         dependencies = [
@@ -74292,7 +74530,7 @@ in
       sources."@types/keyv-3.1.4"
       sources."@types/mime-1.3.3"
       sources."@types/minimatch-5.1.2"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/qs-6.9.8"
       sources."@types/range-parser-1.2.5"
       sources."@types/responselike-1.0.1"
@@ -74422,7 +74660,7 @@ in
       sources."camel-case-4.1.2"
       sources."camelcase-6.3.0"
       sources."caniuse-api-3.0.0"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       (sources."chalk-4.1.2" // {
         dependencies = [
           sources."ansi-styles-4.3.0"
@@ -74436,7 +74674,7 @@ in
       sources."chokidar-3.5.3"
       sources."chownr-2.0.0"
       sources."chrome-trace-event-1.0.3"
-      sources."ci-info-3.8.0"
+      sources."ci-info-3.9.0"
       sources."clean-css-5.3.2"
       sources."clean-stack-2.2.0"
       (sources."clean-webpack-plugin-4.0.0" // {
@@ -74564,7 +74802,7 @@ in
       sources."dot-case-3.0.4"
       sources."duplexer3-0.1.5"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."emoji-regex-8.0.0"
       sources."emojis-list-3.0.0"
       sources."encodeurl-1.0.2"
@@ -74743,7 +74981,7 @@ in
       sources."graphql-15.8.0"
       sources."graphql-tag-2.12.6"
       sources."handle-thing-2.0.1"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-3.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -74841,7 +75079,7 @@ in
         ];
       })
       sources."jimp-compact-0.16.1"
-      sources."joi-17.10.2"
+      sources."joi-17.11.0"
       sources."join-component-1.1.0"
       sources."js-tokens-4.0.0"
       (sources."js-yaml-3.14.1" // {
@@ -75328,7 +75566,7 @@ in
         ];
       })
       sources."terminal-link-2.1.1"
-      (sources."terser-5.20.0" // {
+      (sources."terser-5.21.0" // {
         dependencies = [
           sources."commander-2.20.3"
           sources."source-map-support-0.5.21"
@@ -75534,7 +75772,7 @@ in
       sources."@jridgewell/sourcemap-codec-1.4.15"
       sources."@jridgewell/trace-mapping-0.3.19"
       sources."@types/minimist-1.2.3"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/normalize-package-data-2.4.2"
       sources."@types/prop-types-15.7.8"
       sources."@types/react-18.2.24"
@@ -75565,7 +75803,7 @@ in
       sources."callsites-3.1.0"
       sources."camelcase-5.3.1"
       sources."camelcase-keys-6.2.2"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."chalk-2.4.2"
       sources."chownr-1.1.4"
       sources."ci-info-2.0.0"
@@ -75591,7 +75829,7 @@ in
       })
       sources."delay-5.0.0"
       sources."devtools-protocol-0.0.981744"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."emoji-regex-8.0.0"
       sources."encoding-0.1.13"
       sources."end-of-stream-1.4.4"
@@ -75604,13 +75842,12 @@ in
       sources."find-up-4.1.0"
       sources."fs-constants-1.0.0"
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       sources."gensync-1.0.0-beta.2"
       sources."get-stream-5.2.0"
       sources."glob-7.2.3"
       sources."globals-11.12.0"
       sources."hard-rejection-2.1.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-3.0.0"
       (sources."hosted-git-info-4.1.0" // {
         dependencies = [
@@ -75698,7 +75935,7 @@ in
       })
       sources."quick-lru-4.0.1"
       sources."react-17.0.2"
-      sources."react-devtools-core-4.28.0"
+      sources."react-devtools-core-4.28.4"
       sources."react-reconciler-0.26.2"
       (sources."read-pkg-5.2.0" // {
         dependencies = [
@@ -75841,7 +76078,7 @@ in
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
       sources."@types/cli-progress-3.11.3"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."acorn-8.10.0"
       sources."acorn-walk-8.2.0"
       sources."ajv-6.12.6"
@@ -76377,11 +76614,10 @@ in
       })
       sources."find-up-5.0.0"
       sources."fkill-8.1.1"
-      sources."function-bind-1.1.1"
       sources."fuzzy-search-3.2.1"
       sources."get-stream-6.0.1"
       sources."hard-rejection-2.1.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."hosted-git-info-4.1.0"
       sources."human-signals-2.1.0"
@@ -76546,7 +76782,7 @@ in
       sources."@scure/bip39-1.2.1"
       sources."@types/atob-2.1.2"
       sources."@types/inquirer-6.5.0"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/through-0.0.31"
       sources."ajv-6.12.6"
       sources."ansi-escapes-4.3.2"
@@ -76887,7 +77123,7 @@ in
       })
       sources."gopd-1.0.1"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-bigints-1.0.2"
       sources."has-property-descriptors-1.0.0"
       sources."has-proto-1.0.1"
@@ -77209,7 +77445,7 @@ in
       })
       sources."@types/bn.js-5.1.2"
       sources."@types/lru-cache-5.1.1"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/seedrandom-3.0.1"
       sources."abstract-level-1.0.3"
       (sources."abstract-leveldown-7.2.0" // {
@@ -77335,7 +77571,7 @@ in
       sources."@types/common-tags-1.8.2"
       sources."@types/http-cache-semantics-4.0.2"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/node-fetch-2.6.6"
       sources."@types/responselike-1.0.1"
       sources."@types/yoga-layout-1.9.2"
@@ -77362,7 +77598,7 @@ in
         ];
       })
       sources."camelcase-6.3.0"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       (sources."chalk-4.1.2" // {
         dependencies = [
           sources."ansi-styles-4.3.0"
@@ -77423,7 +77659,7 @@ in
       sources."domhandler-4.3.1"
       sources."domutils-2.8.0"
       sources."dot-prop-5.3.0"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."emoji-regex-8.0.0"
       sources."encoding-0.1.13"
       sources."end-of-stream-1.4.4"
@@ -77499,7 +77735,7 @@ in
       sources."is-valid-path-0.1.1"
       sources."is-wsl-2.2.0"
       sources."isexe-2.0.0"
-      sources."joi-17.10.2"
+      sources."joi-17.11.0"
       sources."js-tokens-4.0.0"
       sources."jsesc-2.5.2"
       sources."json-buffer-3.0.1"
@@ -77751,15 +77987,15 @@ in
   "@gitbeaker/cli" = nodeEnv.buildNodePackage {
     name = "_at_gitbeaker_slash_cli";
     packageName = "@gitbeaker/cli";
-    version = "39.16.0";
+    version = "39.17.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/@gitbeaker/cli/-/cli-39.16.0.tgz";
-      sha512 = "mAbuolRI/YUZSU9kifwdj8PMVbSTEf2UJlGB2NQNMS+243ijqbSiH/3s68a5SBy4sOGPc9aHtmQ2aWJ3/KhEJg==";
+      url = "https://registry.npmjs.org/@gitbeaker/cli/-/cli-39.17.0.tgz";
+      sha512 = "LBJ2dCQV7qbzCuxKEDhkgVcew7Em/S1RiytB9+ZyRXEWzKp8lRnVbipfbmpSfigIjttRjmdhEgA2sBiHlsXodw==";
     };
     dependencies = [
-      sources."@gitbeaker/core-39.16.0"
-      sources."@gitbeaker/requester-utils-39.16.0"
-      sources."@gitbeaker/rest-39.16.0"
+      sources."@gitbeaker/core-39.17.0"
+      sources."@gitbeaker/requester-utils-39.17.0"
+      sources."@gitbeaker/rest-39.17.0"
       sources."ansi-styles-4.3.0"
       sources."call-bind-1.0.2"
       sources."chalk-4.1.2"
@@ -77767,7 +78003,7 @@ in
       sources."color-name-1.1.4"
       sources."function-bind-1.1.1"
       sources."get-intrinsic-1.2.1"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -78140,7 +78376,7 @@ in
       sources."@nodelib/fs.walk-1.2.8"
       sources."@sindresorhus/is-0.14.0"
       sources."@szmarczak/http-timer-1.1.2"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/parse-json-4.0.0"
       sources."@types/websocket-1.0.2"
       sources."abort-controller-3.0.0"
@@ -78298,7 +78534,7 @@ in
       sources."graphql-ws-4.9.0"
       sources."har-schema-2.0.0"
       sources."har-validator-5.1.5"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-bigints-1.0.2"
       sources."has-flag-4.0.0"
       sources."has-property-descriptors-1.0.0"
@@ -78681,7 +78917,7 @@ in
       sources."@nodelib/fs.walk-1.2.8"
       sources."@repeaterjs/repeater-3.0.4"
       sources."@types/estree-1.0.2"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/ws-8.5.6"
       sources."@types/yargs-16.0.5"
       sources."@types/yargs-parser-21.0.1"
@@ -78708,7 +78944,7 @@ in
       sources."bufferutil-4.0.7"
       sources."busboy-1.6.0"
       sources."callsites-3.1.0"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."chalk-2.4.2"
       sources."cliui-7.0.4"
       (sources."code-red-1.0.4" // {
@@ -78731,7 +78967,7 @@ in
       sources."dir-glob-3.0.1"
       sources."dotenv-10.0.0"
       sources."dset-3.1.2"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."emoji-regex-8.0.0"
       sources."encoding-0.1.13"
       sources."error-ex-1.3.2"
@@ -78911,11 +79147,10 @@ in
       sources."flagged-respawn-1.0.1"
       sources."for-in-1.0.2"
       sources."for-own-1.0.0"
-      sources."function-bind-1.1.1"
       sources."global-modules-1.0.0"
       sources."global-prefix-1.0.2"
       sources."grunt-known-options-2.0.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."homedir-polyfill-1.0.3"
       sources."ini-1.3.8"
       sources."interpret-1.1.0"
@@ -79017,7 +79252,7 @@ in
       sources."fresh-0.5.2"
       sources."function-bind-1.1.1"
       sources."get-intrinsic-1.2.1"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
       sources."http-errors-2.0.0"
@@ -79273,7 +79508,7 @@ in
       sources."graceful-fs-4.2.11"
       sources."gulp-cli-2.3.0"
       sources."gulplog-1.0.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-property-descriptors-1.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -79678,7 +79913,7 @@ in
       sources."gopd-1.0.1"
       sources."graceful-fs-4.2.11"
       sources."gulplog-1.0.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-property-descriptors-1.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -79963,7 +80198,7 @@ in
       sources."follow-redirects-1.15.3"
       sources."function-bind-1.1.1"
       sources."get-intrinsic-1.2.1"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -80438,7 +80673,7 @@ in
       sources."@protobufjs/pool-1.1.0"
       sources."@protobufjs/utf8-1.1.0"
       sources."@selderee/plugin-htmlparser2-0.11.0"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/node-fetch-2.6.6"
       sources."@types/tunnel-0.0.3"
       sources."@vscode/l10n-0.0.16"
@@ -80900,7 +81135,7 @@ in
       sources."@smithy/util-utf8-2.0.0"
       sources."@tootallnate/once-2.0.0"
       sources."@types/nanoid-3.0.0"
-      sources."@types/node-20.8.0"
+      sources."@types/node-20.8.2"
       sources."@types/ws-8.5.6"
       sources."abab-2.0.6"
       sources."abbrev-1.1.1"
@@ -81198,7 +81433,7 @@ in
       sources."growly-1.3.0"
       sources."har-schema-2.0.0"
       sources."har-validator-5.1.5"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       (sources."has-ansi-2.0.0" // {
         dependencies = [
           sources."ansi-regex-2.1.1"
@@ -81996,7 +82231,7 @@ in
       sources."function-bind-1.1.1"
       sources."get-intrinsic-1.2.1"
       sources."graphlib-2.1.8"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
       sources."hexoid-1.0.0"
@@ -82104,7 +82339,7 @@ in
       sources."get-caller-file-2.0.5"
       sources."get-intrinsic-1.2.1"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -82385,7 +82620,7 @@ in
       sources."graceful-fs-4.2.11"
       sources."har-schema-2.0.0"
       sources."har-validator-5.1.5"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-ansi-2.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -82834,7 +83069,7 @@ in
         ];
       })
       sources."@oclif/screen-1.0.4"
-      (sources."@putdotio/api-client-8.37.0" // {
+      (sources."@putdotio/api-client-8.38.0" // {
         dependencies = [
           sources."axios-0.21.4"
         ];
@@ -82914,7 +83149,7 @@ in
       sources."glob-parent-5.1.2"
       sources."globby-11.1.0"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -83022,10 +83257,10 @@ in
   katex = nodeEnv.buildNodePackage {
     name = "katex";
     packageName = "katex";
-    version = "0.16.8";
+    version = "0.16.9";
     src = fetchurl {
-      url = "https://registry.npmjs.org/katex/-/katex-0.16.8.tgz";
-      sha512 = "ftuDnJbcbOckGY11OO+zg3OofESlbR5DRl2cmN8HeWeeFIV7wTXvAOx8kEjZjobhA+9wh2fbKeO6cdcA9Mnovg==";
+      url = "https://registry.npmjs.org/katex/-/katex-0.16.9.tgz";
+      sha512 = "fsSYjWS0EEOwvy81j3vRA8TEAhQhKiqO+FQaKWp0m39qwOzHVBgAUBIXWj1pB+O2W3fIpNa6Y9KSKCVbfPhyAQ==";
     };
     dependencies = [
       sources."commander-8.3.0"
@@ -83191,7 +83426,7 @@ in
       sources."bufferutil-4.0.7"
       sources."bytes-3.1.2"
       sources."call-bind-1.0.2"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."canvas-2.11.2"
       sources."chalk-2.4.2"
       sources."chardet-1.6.1"
@@ -83251,7 +83486,7 @@ in
       })
       sources."dotenv-8.6.0"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."emoji-regex-8.0.0"
       sources."encodeurl-1.0.2"
       sources."encoding-0.1.13"
@@ -83338,7 +83573,7 @@ in
       sources."gopd-1.0.1"
       sources."graceful-fs-4.2.11"
       sources."growly-1.3.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-bigints-1.0.2"
       sources."has-flag-3.0.0"
       sources."has-property-descriptors-1.0.0"
@@ -83909,7 +84144,7 @@ in
       })
       sources."chardet-0.7.0"
       sources."chownr-2.0.0"
-      sources."ci-info-3.8.0"
+      sources."ci-info-3.9.0"
       sources."clean-stack-2.2.0"
       sources."cli-cursor-3.1.0"
       sources."cli-spinners-2.9.1"
@@ -84044,7 +84279,6 @@ in
         ];
       })
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       (sources."gauge-4.0.4" // {
         dependencies = [
           sources."emoji-regex-8.0.0"
@@ -84081,7 +84315,7 @@ in
       sources."graceful-fs-4.2.11"
       sources."handlebars-4.7.8"
       sources."hard-rejection-2.1.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."has-unicode-2.0.1"
       sources."hosted-git-info-2.8.9"
@@ -85190,7 +85424,7 @@ in
       sources."graceful-fs-4.2.11"
       sources."har-schema-2.0.0"
       sources."har-validator-5.1.5"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       (sources."has-binary2-1.0.3" // {
         dependencies = [
           sources."isarray-2.0.1"
@@ -85625,7 +85859,7 @@ in
       sources."@types/commander-2.12.2"
       sources."@types/diff-3.5.6"
       sources."@types/get-stdin-5.0.1"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."commander-2.20.3"
       sources."diff-3.5.0"
       sources."get-stdin-5.0.1"
@@ -85865,7 +86099,6 @@ in
       sources."forever-agent-0.6.1"
       sources."form-data-2.3.3"
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       sources."generate-function-2.3.1"
       sources."generate-object-property-1.2.0"
       sources."getpass-0.1.7"
@@ -85886,7 +86119,7 @@ in
           sources."ajv-6.12.6"
         ];
       })
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-ansi-2.0.0"
       sources."has-gulplog-0.1.0"
       sources."http-signature-1.2.0"
@@ -86238,7 +86471,7 @@ in
       sources."function-bind-1.1.1"
       sources."get-intrinsic-1.2.1"
       sources."graphlib-2.1.8"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
       sources."hexoid-1.0.0"
@@ -86844,7 +87077,7 @@ in
       sources."glob-7.2.3"
       sources."got-12.6.0"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
       sources."has-unicode-2.0.1"
@@ -87136,14 +87369,13 @@ in
       })
       sources."fs.extra-1.3.2"
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       sources."gauge-2.7.4"
       sources."getpass-0.1.7"
       sources."glob-7.2.3"
       sources."graceful-fs-4.2.11"
       sources."har-schema-2.0.0"
       sources."har-validator-5.1.5"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-unicode-2.0.1"
       sources."hosted-git-info-2.8.9"
       sources."http-signature-1.2.0"
@@ -87387,11 +87619,11 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.2"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."@types/normalize-package-data-2.4.2"
       sources."@types/responselike-1.0.1"
       sources."aggregate-error-4.0.1"
-      sources."all-package-names-2.0.748"
+      sources."all-package-names-2.0.750"
       sources."ansi-align-3.0.1"
       sources."ansi-escapes-4.3.2"
       sources."ansi-regex-5.0.1"
@@ -87429,7 +87661,7 @@ in
       sources."camelcase-7.0.1"
       sources."chalk-5.3.0"
       sources."chardet-0.7.0"
-      sources."ci-info-3.8.0"
+      sources."ci-info-3.9.0"
       sources."clean-stack-4.2.0"
       sources."cli-boxes-3.0.0"
       sources."cli-cursor-3.1.0"
@@ -87508,7 +87740,6 @@ in
       })
       sources."form-data-encoder-2.1.4"
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       sources."get-stream-6.0.1"
       sources."github-url-from-git-1.5.0"
       sources."glob-7.2.3"
@@ -87517,7 +87748,7 @@ in
       sources."globby-13.2.2"
       sources."got-11.8.6"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       (sources."has-ansi-2.0.0" // {
         dependencies = [
           sources."ansi-regex-2.1.1"
@@ -87958,10 +88189,10 @@ in
   npm = nodeEnv.buildNodePackage {
     name = "npm";
     packageName = "npm";
-    version = "10.1.0";
+    version = "10.2.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/npm/-/npm-10.1.0.tgz";
-      sha512 = "pZ2xybXzNGbJFZEKNbPoEXsE38Xou9VTnxxBk+B3pz0ndsGCs7iWHoUCPSsISU2hjmkWfDkJo3bYKE8RDOg4eg==";
+      url = "https://registry.npmjs.org/npm/-/npm-10.2.0.tgz";
+      sha512 = "Auyq6d4cfg/SY4URjZE2aePLOPzK4lUD+qyMxY/7HbxAvCnOCKtMlyLPcbLSOq9lhEGBZN800S1o+UmfjA5dTg==";
     };
     buildInputs = globalBuildInputs;
     meta = {
@@ -88092,7 +88323,7 @@ in
       sources."@stoplight/spectral-ref-resolver-1.0.4"
       sources."@stoplight/spectral-ruleset-bundler-1.5.2"
       sources."@stoplight/spectral-ruleset-migrator-1.9.5"
-      sources."@stoplight/spectral-rulesets-1.17.0"
+      sources."@stoplight/spectral-rulesets-1.18.0"
       (sources."@stoplight/spectral-runtime-1.1.2" // {
         dependencies = [
           sources."@stoplight/types-12.5.0"
@@ -88104,7 +88335,7 @@ in
       sources."@types/es-aggregate-error-1.0.3"
       sources."@types/estree-0.0.39"
       sources."@types/json-schema-7.0.13"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."@types/sarif-2.1.5"
       sources."@types/urijs-1.19.20"
       sources."abort-controller-3.0.0"
@@ -88223,7 +88454,7 @@ in
       sources."globby-11.1.0"
       sources."gopd-1.0.1"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-bigints-1.0.2"
       sources."has-flag-4.0.0"
       sources."has-property-descriptors-1.0.0"
@@ -88454,7 +88685,7 @@ in
       sources."@jridgewell/sourcemap-codec-1.4.15"
       sources."@jridgewell/trace-mapping-0.3.19"
       sources."@lezer/common-1.1.0"
-      sources."@lezer/lr-1.3.12"
+      sources."@lezer/lr-1.3.13"
       sources."@lmdb/lmdb-darwin-arm64-2.7.11"
       sources."@lmdb/lmdb-darwin-x64-2.7.11"
       sources."@lmdb/lmdb-linux-arm-2.7.11"
@@ -88584,7 +88815,7 @@ in
       sources."buffer-from-1.1.2"
       sources."callsites-3.1.0"
       sources."caniuse-api-3.0.0"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."caseless-0.12.0"
       (sources."chalk-4.1.2" // {
         dependencies = [
@@ -88634,7 +88865,7 @@ in
       sources."dotenv-7.0.0"
       sources."dotenv-expand-5.1.0"
       sources."ecc-jsbn-0.1.2"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."entities-4.5.0"
       sources."error-ex-1.3.2"
       sources."escalade-3.1.1"
@@ -88838,7 +89069,7 @@ in
       })
       sources."symbol-tree-3.2.4"
       sources."term-size-2.2.1"
-      (sources."terser-5.20.0" // {
+      (sources."terser-5.21.0" // {
         dependencies = [
           sources."commander-2.20.3"
         ];
@@ -89016,7 +89247,7 @@ in
       sources."handlebars-4.7.8"
       sources."har-schema-2.0.0"
       sources."har-validator-5.1.5"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-property-descriptors-1.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -89208,7 +89439,7 @@ in
       sources."brace-expansion-1.1.11"
       sources."braces-3.0.2"
       sources."chalk-4.1.2"
-      sources."ci-info-3.8.0"
+      sources."ci-info-3.9.0"
       sources."color-convert-2.0.1"
       sources."color-name-1.1.4"
       sources."concat-map-0.0.1"
@@ -89371,7 +89602,7 @@ in
       sources."glob-7.2.3"
       sources."gopd-1.0.1"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-ansi-2.0.0"
       sources."has-flag-3.0.0"
       sources."has-property-descriptors-1.0.0"
@@ -89742,7 +89973,7 @@ in
       sources."graceful-fs-4.2.11"
       sources."har-schema-2.0.0"
       sources."har-validator-5.1.5"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       (sources."has-binary2-1.0.3" // {
         dependencies = [
           sources."isarray-2.0.1"
@@ -90130,7 +90361,7 @@ in
       sources."@types/normalize-package-data-2.4.2"
       sources."@types/prop-types-15.7.8"
       sources."@types/react-18.2.24"
-      sources."@types/react-dom-18.2.8"
+      sources."@types/react-dom-18.2.9"
       sources."@types/scheduler-0.16.4"
       sources."@types/semver-7.5.3"
       sources."@typescript-eslint/eslint-plugin-6.0.0"
@@ -90182,10 +90413,10 @@ in
       sources."call-bind-1.0.2"
       sources."callsites-3.1.0"
       sources."camelcase-css-2.0.1"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."chalk-2.4.2"
       sources."chokidar-3.5.3"
-      sources."ci-info-3.8.0"
+      sources."ci-info-3.9.0"
       sources."clean-regexp-1.0.0"
       sources."client-only-0.0.1"
       (sources."code-inspector-core-0.1.9" // {
@@ -90230,7 +90461,7 @@ in
       sources."dir-glob-3.0.1"
       sources."dlv-1.1.3"
       sources."doctrine-3.0.0"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."errno-0.1.8"
       sources."error-ex-1.3.2"
       sources."es-abstract-1.22.2"
@@ -90335,7 +90566,7 @@ in
       sources."graceful-fs-4.2.11"
       sources."grapheme-splitter-1.0.4"
       sources."graphemer-1.4.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-bigints-1.0.2"
       sources."has-flag-3.0.0"
       sources."has-property-descriptors-1.0.0"
@@ -90589,7 +90820,7 @@ in
           sources."glob-parent-6.0.2"
         ];
       })
-      (sources."terser-5.20.0" // {
+      (sources."terser-5.21.0" // {
         dependencies = [
           sources."commander-2.20.3"
         ];
@@ -90625,7 +90856,7 @@ in
       sources."util-deprecate-1.0.2"
       sources."v8-compile-cache-lib-3.0.1"
       sources."validate-npm-package-license-3.0.4"
-      sources."vite-4.4.9"
+      sources."vite-4.4.10"
       sources."vite-code-inspector-plugin-0.1.9"
       sources."webpack-code-inspector-plugin-0.1.9"
       sources."which-2.0.2"
@@ -90703,14 +90934,13 @@ in
       sources."from2-2.3.0"
       sources."fs-constants-1.0.0"
       sources."fs-extra-9.1.0"
-      sources."function-bind-1.1.1"
       sources."get-caller-file-2.0.5"
       sources."github-from-package-0.0.0"
       sources."glob-parent-5.1.2"
       sources."globby-11.1.0"
       sources."graceful-fs-4.2.11"
       sources."growly-1.3.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."https-proxy-agent-5.0.1"
       sources."iconv-lite-0.6.3"
@@ -90912,14 +91142,13 @@ in
       sources."fs-extra-8.1.0"
       sources."fs.realpath-1.0.0"
       sources."fsevents-2.3.3"
-      sources."function-bind-1.1.1"
       sources."get-uri-6.0.2"
       sources."git-node-fs-1.0.0"
       sources."git-sha1-0.1.2"
       sources."glob-7.2.3"
       sources."glob-parent-5.1.2"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."http-proxy-agent-7.0.0"
       sources."https-proxy-agent-7.0.2"
@@ -91127,7 +91356,7 @@ in
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."acorn-8.10.0"
       sources."acorn-walk-8.2.0"
       sources."ansi-regex-5.0.1"
@@ -91322,13 +91551,13 @@ in
   prisma = nodeEnv.buildNodePackage {
     name = "prisma";
     packageName = "prisma";
-    version = "5.3.1";
+    version = "5.4.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/prisma/-/prisma-5.3.1.tgz";
-      sha512 = "Wp2msQIlMPHe+5k5Od6xnsI/WNG7UJGgFUJgqv/ygc7kOECZapcSz/iU4NIEzISs3H1W9sFLjAPbg/gOqqtB7A==";
+      url = "https://registry.npmjs.org/prisma/-/prisma-5.4.0.tgz";
+      sha512 = "69rlao0RJ4JcLnJ6VwUS89qhRAdMawby7u10OOkpxZC9RZkDdLIpMj+7zafH2NqEk9roplbmfiAR5FseR7H8fg==";
     };
     dependencies = [
-      sources."@prisma/engines-5.3.1"
+      sources."@prisma/engines-5.4.0"
     ];
     buildInputs = globalBuildInputs;
     meta = {
@@ -91395,7 +91624,7 @@ in
       sources."browserslist-4.22.1"
       sources."caching-transform-4.0.0"
       sources."camelcase-5.3.1"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."chalk-2.4.2"
       sources."clean-stack-2.2.0"
       sources."cliui-6.0.0"
@@ -91408,7 +91637,7 @@ in
       sources."debug-4.3.4"
       sources."decamelize-1.2.0"
       sources."default-require-extensions-3.0.1"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."emoji-regex-8.0.0"
       sources."es6-error-4.1.1"
       sources."escalade-3.1.1"
@@ -91745,7 +91974,7 @@ in
       })
       sources."gopd-1.0.1"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-property-descriptors-1.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -91995,10 +92224,10 @@ in
   pyright = nodeEnv.buildNodePackage {
     name = "pyright";
     packageName = "pyright";
-    version = "1.1.329";
+    version = "1.1.330";
     src = fetchurl {
-      url = "https://registry.npmjs.org/pyright/-/pyright-1.1.329.tgz";
-      sha512 = "5AT98Mi0OYcDiQ5lD1nPJ3cq8gX/HHaXrQ5WjJ/QZkaJtGqnEdrUp5Gq5wBPipWgOnv/l5e50YScaaNDMjoy9Q==";
+      url = "https://registry.npmjs.org/pyright/-/pyright-1.1.330.tgz";
+      sha512 = "njXmRFlcYetFdAbbmUfafwn/RLN3BL8tlGMpqa29W18ogi6Pzynxue3pH/fWl4MQnWlCwsasIpTB//841fpPEw==";
     };
     dependencies = [
       sources."fsevents-2.3.3"
@@ -92054,9 +92283,8 @@ in
       sources."escape-string-regexp-1.0.5"
       sources."figures-3.2.0"
       sources."find-up-2.1.0"
-      sources."function-bind-1.1.1"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."hosted-git-info-2.8.9"
       sources."indent-string-3.2.0"
@@ -92447,7 +92675,7 @@ in
       sources."globals-13.22.0"
       sources."globby-11.1.0"
       sources."graphemer-1.4.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -92923,7 +93151,7 @@ in
       sources."@smithy/config-resolver-2.0.11"
       sources."@smithy/credential-provider-imds-2.0.13"
       sources."@smithy/eventstream-codec-2.0.10"
-      sources."@smithy/fetch-http-handler-2.2.0"
+      sources."@smithy/fetch-http-handler-2.2.1"
       sources."@smithy/hash-node-2.0.10"
       sources."@smithy/invalid-dependency-2.0.10"
       sources."@smithy/is-array-buffer-2.0.0"
@@ -92945,7 +93173,7 @@ in
       sources."@smithy/service-error-classification-2.0.3"
       sources."@smithy/shared-ini-file-loader-2.0.12"
       sources."@smithy/signature-v4-2.0.10"
-      sources."@smithy/smithy-client-2.1.8"
+      sources."@smithy/smithy-client-2.1.9"
       sources."@smithy/types-2.3.4"
       sources."@smithy/url-parser-2.0.10"
       sources."@smithy/util-base64-2.0.0"
@@ -92953,12 +93181,12 @@ in
       sources."@smithy/util-body-length-node-2.1.0"
       sources."@smithy/util-buffer-from-2.0.0"
       sources."@smithy/util-config-provider-2.0.0"
-      sources."@smithy/util-defaults-mode-browser-2.0.12"
-      sources."@smithy/util-defaults-mode-node-2.0.14"
+      sources."@smithy/util-defaults-mode-browser-2.0.13"
+      sources."@smithy/util-defaults-mode-node-2.0.15"
       sources."@smithy/util-hex-encoding-2.0.0"
       sources."@smithy/util-middleware-2.0.3"
       sources."@smithy/util-retry-2.0.3"
-      sources."@smithy/util-stream-2.0.13"
+      sources."@smithy/util-stream-2.0.14"
       sources."@smithy/util-uri-escape-2.0.0"
       sources."@smithy/util-utf8-2.0.0"
       sources."@smithy/util-waiter-2.0.10"
@@ -92968,7 +93196,7 @@ in
       sources."@types/http-cache-semantics-4.0.2"
       sources."@types/keyv-3.1.4"
       sources."@types/lodash-4.14.199"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."@types/responselike-1.0.1"
       sources."@types/ws-8.5.6"
       sources."abort-controller-3.0.0"
@@ -92999,7 +93227,7 @@ in
       sources."at-least-node-1.0.0"
       sources."available-typed-arrays-1.0.5"
       sources."aws-crt-1.18.0"
-      (sources."aws-sdk-2.1468.0" // {
+      (sources."aws-sdk-2.1469.0" // {
         dependencies = [
           sources."buffer-4.9.2"
           sources."ieee754-1.1.13"
@@ -93057,7 +93285,7 @@ in
       })
       sources."chokidar-3.5.3"
       sources."chownr-2.0.0"
-      sources."ci-info-3.8.0"
+      sources."ci-info-3.9.0"
       sources."cli-color-2.0.3"
       sources."cli-cursor-3.1.0"
       sources."cli-progress-footer-2.3.2"
@@ -93187,7 +93415,7 @@ in
       sources."file-type-16.5.4"
       sources."filename-reserved-regex-2.0.0"
       sources."filenamify-4.3.0"
-      sources."filesize-10.0.12"
+      sources."filesize-10.1.0"
       sources."fill-range-7.0.1"
       sources."find-requires-1.0.0"
       sources."flat-5.0.2"
@@ -93216,7 +93444,7 @@ in
       sources."got-11.8.6"
       sources."graceful-fs-4.2.11"
       sources."graphlib-2.1.8"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-3.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -93615,7 +93843,7 @@ in
       sources."global-https://github.com/component/global/archive/v2.0.1.tar.gz"
       sources."har-schema-2.0.0"
       sources."har-validator-5.1.5"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-binary-data-0.1.1"
       sources."has-cors-1.0.3"
       sources."has-proto-1.0.1"
@@ -93953,7 +94181,7 @@ in
       sources."@socket.io/component-emitter-3.1.0"
       sources."@types/cookie-0.4.1"
       sources."@types/cors-2.8.14"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."accepts-1.3.8"
       sources."base64id-2.0.0"
       sources."bufferutil-4.0.7"
@@ -94049,9 +94277,8 @@ in
       sources."es6-promisify-5.0.0"
       sources."escape-string-regexp-1.0.5"
       sources."find-up-5.0.0"
-      sources."function-bind-1.1.1"
       sources."hard-rejection-2.1.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."hosted-git-info-4.1.0"
       sources."http-proxy-agent-2.1.0"
@@ -94257,7 +94484,7 @@ in
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
       sources."@types/estree-1.0.2"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."@types/pug-2.0.7"
       sources."acorn-8.10.0"
       sources."acorn-walk-8.2.0"
@@ -94278,7 +94505,7 @@ in
       sources."buffer-crc32-0.2.13"
       sources."call-bind-1.0.2"
       sources."callsites-3.1.0"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."chalk-2.4.2"
       sources."character-parser-2.2.0"
       sources."chokidar-3.5.3"
@@ -94299,7 +94526,7 @@ in
       sources."detect-indent-6.1.0"
       sources."diff-4.0.2"
       sources."doctypes-1.1.0"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."errno-0.1.8"
       sources."es6-promise-3.3.1"
       sources."escalade-3.1.1"
@@ -94317,7 +94544,7 @@ in
       sources."glob-parent-5.1.2"
       sources."globals-11.12.0"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-3.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -94519,7 +94746,7 @@ in
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."@types/pug-2.0.7"
       (sources."@vscode/emmet-helper-2.8.4" // {
         dependencies = [
@@ -94543,7 +94770,7 @@ in
       sources."browserslist-4.22.1"
       sources."buffer-crc32-0.2.13"
       sources."call-bind-1.0.2"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."chalk-2.4.2"
       sources."character-parser-2.2.0"
       sources."chokidar-3.5.3"
@@ -94562,7 +94789,7 @@ in
       sources."detect-indent-6.1.0"
       sources."diff-4.0.2"
       sources."doctypes-1.1.0"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."emmet-2.4.6"
       sources."errno-0.1.8"
       sources."es6-promise-3.3.1"
@@ -94581,7 +94808,7 @@ in
       sources."glob-parent-5.1.2"
       sources."globals-11.12.0"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-3.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -94808,7 +95035,7 @@ in
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."acorn-8.10.0"
       sources."acorn-walk-8.2.0"
       sources."any-promise-1.3.0"
@@ -94840,10 +95067,9 @@ in
       sources."fill-range-7.0.1"
       sources."fs.realpath-1.0.0"
       sources."fsevents-2.3.3"
-      sources."function-bind-1.1.1"
       sources."glob-7.1.6"
       sources."glob-parent-6.0.2"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."inflight-1.0.6"
       sources."inherits-2.0.4"
       sources."is-binary-path-2.1.0"
@@ -95053,11 +95279,10 @@ in
       sources."flatted-2.0.2"
       sources."format-0.2.2"
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       sources."get-stdin-5.0.1"
       sources."glob-7.2.3"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."hosted-git-info-2.8.9"
       sources."inflight-1.0.6"
@@ -95237,7 +95462,7 @@ in
       sources."functions-have-names-1.2.3"
       sources."get-intrinsic-1.2.1"
       sources."gopd-1.0.1"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-property-descriptors-1.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -95361,7 +95586,6 @@ in
       sources."format-0.2.2"
       sources."from-0.1.7"
       sources."fs.realpath-1.0.0"
-      sources."function-bind-1.1.1"
       (sources."get-stream-4.1.0" // {
         dependencies = [
           sources."pump-3.0.0"
@@ -95378,7 +95602,7 @@ in
       sources."got-9.6.0"
       sources."graceful-fs-4.2.11"
       sources."hard-rejection-2.1.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-3.0.0"
       sources."has-yarn-2.1.0"
       sources."hast-util-embedded-1.0.6"
@@ -95947,7 +96171,7 @@ in
       sources."get-symbol-description-1.0.0"
       sources."globalthis-1.0.3"
       sources."gopd-1.0.1"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-bigints-1.0.2"
       sources."has-property-descriptors-1.0.0"
       sources."has-proto-1.0.1"
@@ -96058,7 +96282,7 @@ in
       sources."@types/cors-2.8.14"
       sources."@types/http-cache-semantics-4.0.2"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."@types/responselike-1.0.1"
       sources."abbrev-1.1.1"
       sources."abstract-logging-2.0.1"
@@ -96187,7 +96411,7 @@ in
       sources."got-11.8.5"
       sources."graceful-fs-4.2.11"
       sources."grapheme-splitter-1.0.4"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -96632,7 +96856,7 @@ in
       sources."grapheme-splitter-1.0.4"
       sources."har-schema-2.0.0"
       sources."har-validator-5.1.5"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-binary2-1.0.3"
       sources."has-cors-1.1.0"
       sources."has-flag-3.0.0"
@@ -97140,7 +97364,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.2"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."@types/responselike-1.0.1"
       sources."abbrev-1.1.1"
       sources."abstract-logging-2.0.1"
@@ -97608,7 +97832,7 @@ in
       sources."@types/cacheable-request-6.0.3"
       sources."@types/http-cache-semantics-4.0.2"
       sources."@types/keyv-3.1.4"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."@types/responselike-1.0.1"
       sources."abbrev-1.1.1"
       sources."abstract-logging-2.0.1"
@@ -98547,7 +98771,7 @@ in
       sources."@tsconfig/node12-1.0.11"
       sources."@tsconfig/node14-1.0.3"
       sources."@tsconfig/node16-1.0.4"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."acorn-8.10.0"
       sources."acorn-walk-8.2.0"
       sources."arg-4.1.3"
@@ -98663,7 +98887,7 @@ in
       sources."@types/debug-4.1.9"
       sources."@types/is-empty-1.2.1"
       sources."@types/ms-0.7.32"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."@types/supports-color-8.1.1"
       sources."@types/unist-3.0.0"
       sources."@ungap/structured-clone-1.2.0"
@@ -98680,7 +98904,7 @@ in
           sources."color-name-1.1.3"
         ];
       })
-      sources."ci-info-3.8.0"
+      sources."ci-info-3.9.0"
       sources."color-convert-2.0.1"
       sources."color-name-1.1.4"
       sources."concat-stream-2.0.0"
@@ -99080,10 +99304,10 @@ in
   vercel = nodeEnv.buildNodePackage {
     name = "vercel";
     packageName = "vercel";
-    version = "32.3.1";
+    version = "32.4.1";
     src = fetchurl {
-      url = "https://registry.npmjs.org/vercel/-/vercel-32.3.1.tgz";
-      sha512 = "XPwkXNbsqyqGy4kNo5T2At9TK71rfT/d9t55bUTkhWCHv62CZrZ+HdKrkZf2knx3mi11zeCWAU+2GvX9G1+3hw==";
+      url = "https://registry.npmjs.org/vercel/-/vercel-32.4.1.tgz";
+      sha512 = "cULmLvceDaluXz2usPtPYhb9y/jwjWolAjBBbG1DLGQmxVlnHVHTOJrYPaq2ioujQpU0yi92+RQPdzjzOY6aEg==";
     };
     dependencies = [
       sources."@cspotcode/source-map-support-0.8.1"
@@ -99135,22 +99359,22 @@ in
       sources."@tsconfig/node16-1.0.4"
       sources."@types/json-schema-7.0.13"
       sources."@types/node-14.18.33"
-      sources."@vercel/build-utils-7.2.1"
+      sources."@vercel/build-utils-7.2.2"
       sources."@vercel/error-utils-2.0.1"
       sources."@vercel/fun-1.1.0"
       sources."@vercel/gatsby-plugin-vercel-analytics-1.0.11"
-      (sources."@vercel/gatsby-plugin-vercel-builder-2.0.6" // {
+      (sources."@vercel/gatsby-plugin-vercel-builder-2.0.7" // {
         dependencies = [
           sources."fs-extra-11.1.0"
           sources."jsonfile-6.1.0"
           sources."universalify-2.0.0"
         ];
       })
-      sources."@vercel/go-3.0.2"
+      sources."@vercel/go-3.0.3"
       sources."@vercel/hydrogen-1.0.1"
-      sources."@vercel/next-4.0.8"
-      sources."@vercel/nft-0.24.1"
-      (sources."@vercel/node-3.0.6" // {
+      sources."@vercel/next-4.0.10"
+      sources."@vercel/nft-0.24.2"
+      (sources."@vercel/node-3.0.7" // {
         dependencies = [
           sources."async-listen-3.0.0"
           sources."node-fetch-2.6.9"
@@ -99158,12 +99382,12 @@ in
         ];
       })
       sources."@vercel/python-4.0.2"
-      (sources."@vercel/redwood-2.0.3" // {
+      (sources."@vercel/redwood-2.0.4" // {
         dependencies = [
           sources."semver-6.3.1"
         ];
       })
-      sources."@vercel/remix-builder-2.0.8"
+      sources."@vercel/remix-builder-2.0.9"
       (sources."@vercel/routing-utils-3.0.0" // {
         dependencies = [
           sources."ajv-6.12.6"
@@ -99172,7 +99396,7 @@ in
         ];
       })
       sources."@vercel/ruby-2.0.2"
-      sources."@vercel/static-build-2.0.7"
+      sources."@vercel/static-build-2.0.8"
       sources."@vercel/static-config-3.0.0"
       sources."abbrev-1.1.1"
       sources."acorn-8.10.0"
@@ -99526,7 +99750,7 @@ in
       sources."glob-parent-6.0.2"
       sources."globals-13.22.0"
       sources."graphemer-1.4.0"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -99967,7 +100191,7 @@ in
       sources."@types/eslint-scope-3.7.5"
       sources."@types/estree-1.0.2"
       sources."@types/json-schema-7.0.13"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."@webassemblyjs/ast-1.11.6"
       sources."@webassemblyjs/floating-point-hex-parser-1.11.6"
       sources."@webassemblyjs/helper-api-error-1.11.6"
@@ -99991,10 +100215,10 @@ in
       sources."ajv-keywords-3.5.2"
       sources."browserslist-4.22.1"
       sources."buffer-from-1.1.2"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."chrome-trace-event-1.0.3"
       sources."commander-2.20.3"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."enhanced-resolve-5.15.0"
       sources."es-module-lexer-1.3.1"
       sources."escalade-3.1.1"
@@ -100030,7 +100254,7 @@ in
       sources."source-map-support-0.5.21"
       sources."supports-color-8.1.1"
       sources."tapable-2.2.1"
-      sources."terser-5.20.0"
+      sources."terser-5.21.0"
       sources."terser-webpack-plugin-5.3.9"
       sources."update-browserslist-db-1.0.13"
       sources."uri-js-4.4.1"
@@ -100068,7 +100292,7 @@ in
       sources."@types/eslint-scope-3.7.5"
       sources."@types/estree-1.0.2"
       sources."@types/json-schema-7.0.13"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."@webassemblyjs/ast-1.11.6"
       sources."@webassemblyjs/floating-point-hex-parser-1.11.6"
       sources."@webassemblyjs/helper-api-error-1.11.6"
@@ -100095,13 +100319,13 @@ in
       sources."ajv-keywords-3.5.2"
       sources."browserslist-4.22.1"
       sources."buffer-from-1.1.2"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."chrome-trace-event-1.0.3"
       sources."clone-deep-4.0.1"
       sources."colorette-2.0.20"
       sources."commander-10.0.1"
       sources."cross-spawn-7.0.3"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."enhanced-resolve-5.15.0"
       sources."envinfo-7.10.0"
       sources."es-module-lexer-1.3.1"
@@ -100118,10 +100342,9 @@ in
       sources."fast-json-stable-stringify-2.1.0"
       sources."fastest-levenshtein-1.0.16"
       sources."find-up-4.1.0"
-      sources."function-bind-1.1.1"
       sources."glob-to-regexp-0.4.1"
       sources."graceful-fs-4.2.11"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."import-local-3.1.0"
       sources."interpret-3.1.1"
@@ -100165,7 +100388,7 @@ in
       sources."supports-color-8.1.1"
       sources."supports-preserve-symlinks-flag-1.0.0"
       sources."tapable-2.2.1"
-      (sources."terser-5.20.0" // {
+      (sources."terser-5.21.0" // {
         dependencies = [
           sources."commander-2.20.3"
         ];
@@ -100220,7 +100443,7 @@ in
       sources."@types/http-proxy-1.17.12"
       sources."@types/json-schema-7.0.13"
       sources."@types/mime-1.3.3"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."@types/qs-6.9.8"
       sources."@types/range-parser-1.2.5"
       sources."@types/retry-0.12.0"
@@ -100271,7 +100494,7 @@ in
       sources."bufferutil-4.0.7"
       sources."bytes-3.0.0"
       sources."call-bind-1.0.2"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."chokidar-3.5.3"
       sources."chrome-trace-event-1.0.3"
       sources."colorette-2.0.20"
@@ -100299,7 +100522,7 @@ in
       sources."dns-equal-1.0.0"
       sources."dns-packet-5.6.1"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."encodeurl-1.0.2"
       sources."enhanced-resolve-5.15.0"
       sources."es-module-lexer-1.3.1"
@@ -100341,7 +100564,7 @@ in
       sources."glob-to-regexp-0.4.1"
       sources."graceful-fs-4.2.11"
       sources."handle-thing-2.0.1"
-      sources."has-1.0.3"
+      sources."has-1.0.4"
       sources."has-flag-4.0.0"
       sources."has-proto-1.0.1"
       sources."has-symbols-1.0.3"
@@ -100479,7 +100702,7 @@ in
       sources."strip-final-newline-2.0.0"
       sources."supports-color-8.1.1"
       sources."tapable-2.2.1"
-      sources."terser-5.20.0"
+      sources."terser-5.21.0"
       (sources."terser-webpack-plugin-5.3.9" // {
         dependencies = [
           sources."ajv-6.12.6"
@@ -100550,7 +100773,7 @@ in
       sources."@types/eslint-scope-3.7.5"
       sources."@types/estree-1.0.2"
       sources."@types/json-schema-7.0.13"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."@webassemblyjs/ast-1.11.6"
       sources."@webassemblyjs/floating-point-hex-parser-1.11.6"
       sources."@webassemblyjs/helper-api-error-1.11.6"
@@ -100576,11 +100799,11 @@ in
       sources."braces-3.0.2"
       sources."browserslist-4.22.1"
       sources."buffer-from-1.1.2"
-      sources."caniuse-lite-1.0.30001542"
+      sources."caniuse-lite-1.0.30001543"
       sources."chrome-trace-event-1.0.3"
       sources."commander-2.20.3"
       sources."dir-glob-3.0.1"
-      sources."electron-to-chromium-1.4.538"
+      sources."electron-to-chromium-1.4.540"
       sources."enhanced-resolve-5.15.0"
       sources."es-module-lexer-1.3.1"
       sources."escalade-3.1.1"
@@ -100639,7 +100862,7 @@ in
       sources."source-map-support-0.5.21"
       sources."supports-color-8.1.1"
       sources."tapable-2.2.1"
-      sources."terser-5.20.0"
+      sources."terser-5.21.0"
       (sources."terser-webpack-plugin-5.3.9" // {
         dependencies = [
           sources."ajv-6.12.6"
@@ -100693,7 +100916,7 @@ in
       sources."@protobufjs/pool-1.1.0"
       sources."@protobufjs/utf8-1.1.0"
       sources."@types/long-4.0.2"
-      sources."@types/node-20.8.1"
+      sources."@types/node-20.8.2"
       sources."@webtorrent/http-node-1.3.0"
       sources."addr-to-ip-port-1.5.4"
       sources."airplay-js-0.3.0"
@@ -101213,13 +101436,13 @@ in
       sources."stoppable-1.1.0"
       sources."to-regex-range-5.0.1"
       sources."tslib-2.6.2"
-      sources."undici-5.25.3"
+      sources."undici-5.25.4"
       sources."utf-8-validate-6.0.3"
       sources."workerd-1.20230922.0"
       sources."ws-8.14.2"
       sources."xxhash-wasm-1.0.2"
       sources."youch-3.3.2"
-      sources."zod-3.22.2"
+      sources."zod-3.22.3"
     ];
     buildInputs = globalBuildInputs;
     meta = {
