From: "workflow" <4farlion@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add coc-flutter NPM dependency
Date: Fri, 30 Jul 2021 05:01:27 +0000
Message-ID: <132019.patch.bb426117beec@nixpkgs.nixlore.dev>
In-Reply-To: <132019@nixpkgs.nixlore.dev>
References: <132019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132019/commits/bb426117beec29e9712031a1ccb70dd6a0d0123d
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |   1 +
 .../node-packages/node-packages.nix           | 771 ++++++++++--------
 2 files changed, 425 insertions(+), 347 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 7056a985faee..48e83f691917 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -55,6 +55,7 @@
 , "coc-emmet"
 , "coc-eslint"
 , "coc-explorer"
+, "coc-flutter"
 , "coc-git"
 , "coc-go"
 , "coc-highlight"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index 61504c5e64d9..de068fb318d0 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -481,31 +481,31 @@ let
         sha512 = "+D3xnPD5985iphgAqgUerBDs371a2WzzoEVi7eHJUMMsP/gEnSTdSH0HNxsqhYv6CW4EdKtvDAQdAwA1VtCf2A==";
       };
     };
-    "@aws-sdk/client-s3-3.67.0" = {
+    "@aws-sdk/client-s3-3.72.0" = {
       name = "_at_aws-sdk_slash_client-s3";
       packageName = "@aws-sdk/client-s3";
-      version = "3.67.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/client-s3/-/client-s3-3.67.0.tgz";
-        sha512 = "+wSWhkxXG8mY5rlsTXdDaYULpzq8AZ3B2TZKVGEXb6zs1txedyWSYeZr6ENpBoxtJepmlwXDC7oRm39eVoRixw==";
+        url = "https://registry.npmjs.org/@aws-sdk/client-s3/-/client-s3-3.72.0.tgz";
+        sha512 = "WQnNs++yTsBARaZqpxIAB3CX9BrqgxnLo4g/wT8cLqRilhL8OY1KPowe8SptXcXbo2AdAuAtcFK2GC+MYcCgmg==";
       };
     };
-    "@aws-sdk/client-sso-3.67.0" = {
+    "@aws-sdk/client-sso-3.72.0" = {
       name = "_at_aws-sdk_slash_client-sso";
       packageName = "@aws-sdk/client-sso";
-      version = "3.67.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/client-sso/-/client-sso-3.67.0.tgz";
-        sha512 = "njBLSqX2+4eTjeptODxdYgBC8cYwwNE3VwrIFgf+nosIo8Ll07evZgHhfZsyURou0cUUpxFInDf1KaAotH9lBQ==";
+        url = "https://registry.npmjs.org/@aws-sdk/client-sso/-/client-sso-3.72.0.tgz";
+        sha512 = "mQ2qSy5chVTzNo17kcOtylp8gUJr2SIx7ZkaC5ZUrA9RZu673XKFm1SXvL0aBw1LQBioKU2kGNwsUSDunXulpQ==";
       };
     };
-    "@aws-sdk/client-sts-3.67.0" = {
+    "@aws-sdk/client-sts-3.72.0" = {
       name = "_at_aws-sdk_slash_client-sts";
       packageName = "@aws-sdk/client-sts";
-      version = "3.67.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/client-sts/-/client-sts-3.67.0.tgz";
-        sha512 = "gTWQU/4tPQLMJpLXgSbUss5s5dsyxpXJW2gWosvLLtX5QlchGBzWEawoA3QIxFRkNJrXqLyaVDBdFFqB+l0mVQ==";
+        url = "https://registry.npmjs.org/@aws-sdk/client-sts/-/client-sts-3.72.0.tgz";
+        sha512 = "m6nEXe5wi7Cx9DHBFOji+i2tn+EXNlBC2BymlFZ+KerxAfjLyu9U16Xx9VzmfnQS5dz0Fyh0DLBIcI9DY5+ywQ==";
       };
     };
     "@aws-sdk/config-resolver-3.58.0" = {
@@ -535,22 +535,22 @@ let
         sha512 = "CdtnTQ9zqLx1FbXdbgjijLbMcIWOyQM03TFaLSCjI3FNbUwyt3T7StBU9tj/LtbypHhSdXyQBpzUtXTOMWCEhg==";
       };
     };
-    "@aws-sdk/credential-provider-ini-3.67.0" = {
+    "@aws-sdk/credential-provider-ini-3.72.0" = {
       name = "_at_aws-sdk_slash_credential-provider-ini";
       packageName = "@aws-sdk/credential-provider-ini";
-      version = "3.67.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/credential-provider-ini/-/credential-provider-ini-3.67.0.tgz";
-        sha512 = "47uNhLsd2eKWOa+alsyoT48TbtIfYtIJmC85APunHczqfpUC1YHOyHZ3pCzByGrgx4khjnJ323gfq9kreEHCvA==";
+        url = "https://registry.npmjs.org/@aws-sdk/credential-provider-ini/-/credential-provider-ini-3.72.0.tgz";
+        sha512 = "KeZAywZ5CxEUIRvIpxRiOkRUwGy+rTTGTfjQz/Mz6AUj+nx+8M5WnSLRgENcwXmX59A7VdqosvD1jnRiXJjmPg==";
       };
     };
-    "@aws-sdk/credential-provider-node-3.67.0" = {
+    "@aws-sdk/credential-provider-node-3.72.0" = {
       name = "_at_aws-sdk_slash_credential-provider-node";
       packageName = "@aws-sdk/credential-provider-node";
-      version = "3.67.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/credential-provider-node/-/credential-provider-node-3.67.0.tgz";
-        sha512 = "nxBUJ4rANue9MWQyhrmkZwuKVVpwbUXEqyMwJD1uxEZnYXksmAoVxKW/m4vxy1nh/65wAFCCipeLmqYzwJ8m0A==";
+        url = "https://registry.npmjs.org/@aws-sdk/credential-provider-node/-/credential-provider-node-3.72.0.tgz";
+        sha512 = "8yNNILXPAD9RlcKI0aronXOgwF9vRZQqEwPuvkurCPFQFt+OM/4/HTJns2NSVmImKDMV36sG+6Ld6aJEVW4cLQ==";
       };
     };
     "@aws-sdk/credential-provider-process-3.58.0" = {
@@ -562,13 +562,13 @@ let
         sha512 = "npgFqPUjMhUamf1FvJjBYUdpbWx8XWkKCwJsX73I7IYQAvAi2atCOkdtKq+4rds0VWAYu6vzlaI1tXgFxjOPNQ==";
       };
     };
-    "@aws-sdk/credential-provider-sso-3.67.0" = {
+    "@aws-sdk/credential-provider-sso-3.72.0" = {
       name = "_at_aws-sdk_slash_credential-provider-sso";
       packageName = "@aws-sdk/credential-provider-sso";
-      version = "3.67.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/credential-provider-sso/-/credential-provider-sso-3.67.0.tgz";
-        sha512 = "AwS7tvA++2li0+yZkiCL1zk56EC3N6fDXWDqPEG/lKuviwyv1B+up6r/6ks7ADWbXuOKzrmslS7rn3DT2ZUkig==";
+        url = "https://registry.npmjs.org/@aws-sdk/credential-provider-sso/-/credential-provider-sso-3.72.0.tgz";
+        sha512 = "2NGjF2gMls5f/9QbUQEHR9kbVGePLI7EXVOyPb1H6DvQLp54keMVdTlSzKlRIcGUNd4MBYuDJak8Slf976/UVw==";
       };
     };
     "@aws-sdk/credential-provider-web-identity-3.55.0" = {
@@ -589,13 +589,13 @@ let
         sha512 = "vTdVFLIHGZTx/Anp9GpkTXVuvwSCNOecTutU5Py4i6fATgefWiSutc5Xc/FLujBSc0EhAXDGZIcTMpZC7jUpeg==";
       };
     };
-    "@aws-sdk/eventstream-serde-browser-3.58.0" = {
+    "@aws-sdk/eventstream-serde-browser-3.72.0" = {
       name = "_at_aws-sdk_slash_eventstream-serde-browser";
       packageName = "@aws-sdk/eventstream-serde-browser";
-      version = "3.58.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/eventstream-serde-browser/-/eventstream-serde-browser-3.58.0.tgz";
-        sha512 = "oR5yoOoJrTSUKwbxZSt37bZgMXUUSsOub96E6SOb8wh8TMq2f0wvqeO8A+aaxY487gKpzuVUClp7jSQ9LgiVcw==";
+        url = "https://registry.npmjs.org/@aws-sdk/eventstream-serde-browser/-/eventstream-serde-browser-3.72.0.tgz";
+        sha512 = "UhMZ4P60mZu7G+craAdkRgR4/n3lWAgrNp1upgN2W8RLEQwhqY3qHiUdn/kp6qvontwHnxZkXNB+5Zm5pcP8bQ==";
       };
     };
     "@aws-sdk/eventstream-serde-config-resolver-3.55.0" = {
@@ -607,22 +607,22 @@ let
         sha512 = "NTJHLq1sbXyXAaJucKvcdN3Svr/fM2TjHEC3l8P/torFjIsX1+Ykpi8tZt8KsX8RjoUTTfKylh41AjJq0K9X4Q==";
       };
     };
-    "@aws-sdk/eventstream-serde-node-3.58.0" = {
+    "@aws-sdk/eventstream-serde-node-3.72.0" = {
       name = "_at_aws-sdk_slash_eventstream-serde-node";
       packageName = "@aws-sdk/eventstream-serde-node";
-      version = "3.58.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/eventstream-serde-node/-/eventstream-serde-node-3.58.0.tgz";
-        sha512 = "U1DnRVfvKOXty+Bei6oqhRWFzGWzxl0OFHtev9GzC7BE/E6s4Gn695o+NO+9IwQgjOlc/JsGyAcWevq3MDxymg==";
+        url = "https://registry.npmjs.org/@aws-sdk/eventstream-serde-node/-/eventstream-serde-node-3.72.0.tgz";
+        sha512 = "woemBkQ3O7mTiT3kdJH72s3lQLhr2B7hxRhYeaa1xQf1UjLJkKXL5PEOOrcylmxLdF6rYLsFs8Y/Hr4FZfqAqA==";
       };
     };
-    "@aws-sdk/eventstream-serde-universal-3.58.0" = {
+    "@aws-sdk/eventstream-serde-universal-3.72.0" = {
       name = "_at_aws-sdk_slash_eventstream-serde-universal";
       packageName = "@aws-sdk/eventstream-serde-universal";
-      version = "3.58.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/eventstream-serde-universal/-/eventstream-serde-universal-3.58.0.tgz";
-        sha512 = "w7czmMNvCCspJi8Ij0lTByCiuYBhyNzYTM1wv33vtF7dL+FJgi4W4c5WFAOtvpsPulobY013TWCjPJG+V0IPGQ==";
+        url = "https://registry.npmjs.org/@aws-sdk/eventstream-serde-universal/-/eventstream-serde-universal-3.72.0.tgz";
+        sha512 = "iIaDC/2xgK+2kLiOPJv8wMDCCtI2JB8bkeac6cQOfn4hZGQdP6fvRGFWD2R8//VR52H68N2vrhCXHvtjnF4iFg==";
       };
     };
     "@aws-sdk/fetch-http-handler-3.58.0" = {
@@ -715,13 +715,13 @@ let
         sha512 = "nx6X6qLPwvbJrGoPxXSu4tsOek2eRnnjk78hhRUDfxFewpHJQLSPlyNKkXAo+C3syVALe6RJRmUYu5bShY6FfA==";
       };
     };
-    "@aws-sdk/middleware-flexible-checksums-3.58.0" = {
+    "@aws-sdk/middleware-flexible-checksums-3.72.0" = {
       name = "_at_aws-sdk_slash_middleware-flexible-checksums";
       packageName = "@aws-sdk/middleware-flexible-checksums";
-      version = "3.58.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/middleware-flexible-checksums/-/middleware-flexible-checksums-3.58.0.tgz";
-        sha512 = "R8S3U1boaIb7+kYhLJBks7rv/eaGj7I5T/2CgmcGY1BJBUU0h0arjPC7eeA/5wV29EHapoxVYQvJda//706rCw==";
+        url = "https://registry.npmjs.org/@aws-sdk/middleware-flexible-checksums/-/middleware-flexible-checksums-3.72.0.tgz";
+        sha512 = "lrwTmpygp6bxGRi6kbMq+EtTW5nsts+B7Wj7MA8PBIQsKU06T2tYxjDBYOyHB1MiVhltlq+vebBvacT64KsbFA==";
       };
     };
     "@aws-sdk/middleware-header-default-3.58.0" = {
@@ -886,13 +886,13 @@ let
         sha512 = "e+2FLgo+eDx7oh7ap5HngN9XSVMxredAVztLHxCcSN0lFHHHzMa8b2SpXbaowUxQHh7ziymSqvOrPYFQ71Filg==";
       };
     };
-    "@aws-sdk/s3-request-presigner-3.67.0" = {
+    "@aws-sdk/s3-request-presigner-3.72.0" = {
       name = "_at_aws-sdk_slash_s3-request-presigner";
       packageName = "@aws-sdk/s3-request-presigner";
-      version = "3.67.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/s3-request-presigner/-/s3-request-presigner-3.67.0.tgz";
-        sha512 = "GOkB+k5EVSRJg6v3th8Ynhrh89hIW4uP0CjrKChvrDpBOyU2cFN0yLYtIVKaY6FZh7wanMGLhDzCsHPnpBKmfQ==";
+        url = "https://registry.npmjs.org/@aws-sdk/s3-request-presigner/-/s3-request-presigner-3.72.0.tgz";
+        sha512 = "6CxvI0tdamXn58OEmg59YHZPpsiLvCDtbijs9JhCYxvMblhkyPwWZglsZgcEkzIEPySe9RTZ5/BTHn6FzAe4xw==";
       };
     };
     "@aws-sdk/service-error-classification-3.55.0" = {
@@ -931,13 +931,13 @@ let
         sha512 = "Akvc8G9Del2+umg0R/5Gc/PWgQwbxxTXdnm6YTHtDzvyPPiYWBs6au6WqJQqcqk07gcQV67MLVqFFhnFuLlcVg==";
       };
     };
-    "@aws-sdk/smithy-client-3.55.0" = {
+    "@aws-sdk/smithy-client-3.72.0" = {
       name = "_at_aws-sdk_slash_smithy-client";
       packageName = "@aws-sdk/smithy-client";
-      version = "3.55.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/smithy-client/-/smithy-client-3.55.0.tgz";
-        sha512 = "YgBpqg6R3Qg8CH9biOP1N1lYTvh8VLGD6AoDGgy/R1dQSqRQuxgKANLl3DOVcZnIZLsw4TdB0m7U+ZPtirPR1Q==";
+        url = "https://registry.npmjs.org/@aws-sdk/smithy-client/-/smithy-client-3.72.0.tgz";
+        sha512 = "eQ2pEzxtS1Vz1XyNKzG4Z+mtfwRzcAs4FUQP0wrrYVJMsIdI0X4vvro8gYGoBbQtOz65uY3XqQdLuXX/SabTQg==";
       };
     };
     "@aws-sdk/types-3.55.0" = {
@@ -1021,31 +1021,31 @@ let
         sha512 = "30dzofQQfx6tp1jVZkZ0DGRsT0wwC15nEysKRiAcjncM64A0Cm6sra77d0os3vbKiKoPCI/lMsFr4o3533+qvQ==";
       };
     };
-    "@aws-sdk/util-create-request-3.58.0" = {
+    "@aws-sdk/util-create-request-3.72.0" = {
       name = "_at_aws-sdk_slash_util-create-request";
       packageName = "@aws-sdk/util-create-request";
-      version = "3.58.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/util-create-request/-/util-create-request-3.58.0.tgz";
-        sha512 = "EP6HLQHc8RxjSJ95Ca9Ppp5F0aS6QNSQg03hbjcpmKK42h8dtuXFp5qGAu35VxUg6IRztN2x7lpa+b3d/SdDoQ==";
+        url = "https://registry.npmjs.org/@aws-sdk/util-create-request/-/util-create-request-3.72.0.tgz";
+        sha512 = "SRxo1RWQ9e7QonuIH8oNEiOJTtasOtYNRD5QYwbJKhNkB4Z6AaE00V28AjrdS/+rMOcb0DKugXZ8Nhbd+n+K0g==";
       };
     };
-    "@aws-sdk/util-defaults-mode-browser-3.55.0" = {
+    "@aws-sdk/util-defaults-mode-browser-3.72.0" = {
       name = "_at_aws-sdk_slash_util-defaults-mode-browser";
       packageName = "@aws-sdk/util-defaults-mode-browser";
-      version = "3.55.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/util-defaults-mode-browser/-/util-defaults-mode-browser-3.55.0.tgz";
-        sha512 = "OS3gAwR84bHz7ObhjsSJM+grfeaBq3leGrj7xiX4BH3C8J+c10GMo3fqx1pV8Fq5F+9lMmhHpfOocD63SN5Q8A==";
+        url = "https://registry.npmjs.org/@aws-sdk/util-defaults-mode-browser/-/util-defaults-mode-browser-3.72.0.tgz";
+        sha512 = "xeoh4jdq+tpZWDwGeXeoAQI+rZaCBEicjumBcqfzkRFE3DyaeyPHn3hiKGSR13R+P6Uf86aqaRNmWAeZZjeE0w==";
       };
     };
-    "@aws-sdk/util-defaults-mode-node-3.58.0" = {
+    "@aws-sdk/util-defaults-mode-node-3.72.0" = {
       name = "_at_aws-sdk_slash_util-defaults-mode-node";
       packageName = "@aws-sdk/util-defaults-mode-node";
-      version = "3.58.0";
+      version = "3.72.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@aws-sdk/util-defaults-mode-node/-/util-defaults-mode-node-3.58.0.tgz";
-        sha512 = "KNUCp0MXI+z3Z3pQCKDkx3Stdy1TXDjcUB+ZJFxRTJGIuBYwX4fV6G8s/zeFJi5Qv1ztR3CJ9fWJGsrx9mQ5EA==";
+        url = "https://registry.npmjs.org/@aws-sdk/util-defaults-mode-node/-/util-defaults-mode-node-3.72.0.tgz";
+        sha512 = "Qf4BZmjWTaWaWbIhra/il8zUAdYY6G4JIcg9WMzQgnh1L/iXpCZddInfB2zT4j5rSAuBf5Ov2T6zvtw3/KOh6Q==";
       };
     };
     "@aws-sdk/util-format-url-3.58.0" = {
@@ -2353,13 +2353,13 @@ let
         sha512 = "TmKSNO4D5rzhL5bjWFcVHHLETzfQ/AmbKpKPOSjlP0WoHZ6L911fgoOKY4Alp/emzG4cHJdyN49zpgkbXFEHHw==";
       };
     };
-    "@blueprintjs/colors-4.0.5" = {
+    "@blueprintjs/colors-4.1.0" = {
       name = "_at_blueprintjs_slash_colors";
       packageName = "@blueprintjs/colors";
-      version = "4.0.5";
+      version = "4.1.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@blueprintjs/colors/-/colors-4.0.5.tgz";
-        sha512 = "5ewWnDdUzyP7hnfidIPyAykGmjHAY2xjcUPM3J2hmnAQ4FORWPv7Mr3PJ9D0D7GfZV/ACx3URRclE1MXfvVlGA==";
+        url = "https://registry.npmjs.org/@blueprintjs/colors/-/colors-4.1.0.tgz";
+        sha512 = "aXgkEBg2oEz6lCE/sidvREUzQF7eJq2R8BvfOcQ1ICV4r/KVFszee6seA12ZtVaphfvuR4EE/raH6F1d0f4y7g==";
       };
     };
     "@blueprintjs/core-3.54.0" = {
@@ -3424,6 +3424,51 @@ let
         sha512 = "QRVtqJuS1mcT56oHpVegkKBlgtWjXw/gHNWO3eL9oyB5Sc7HBoc2OLG/nYpVfT/Jejvo3NUrD0Udk7XgoyDKkA==";
       };
     };
+    "@envelop/core-2.3.1" = {
+      name = "_at_envelop_slash_core";
+      packageName = "@envelop/core";
+      version = "2.3.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@envelop/core/-/core-2.3.1.tgz";
+        sha512 = "AnYUci7EGyA8flml881lDvVDl6n/u6GQpVIOTsZVO29d4/rPqSJ2KFguDD3mjDL406doTTLNuDI4ndxfJl6fmQ==";
+      };
+    };
+    "@envelop/disable-introspection-3.3.1" = {
+      name = "_at_envelop_slash_disable-introspection";
+      packageName = "@envelop/disable-introspection";
+      version = "3.3.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@envelop/disable-introspection/-/disable-introspection-3.3.1.tgz";
+        sha512 = "THR8UnRQQB5nCLmITXvebwXwSHvFjS+ThA3RRVXpFX9EupMbTFN5a4NHty7+BYD798c3VrBZ/InbMlEWqw1c9g==";
+      };
+    };
+    "@envelop/parser-cache-4.3.1" = {
+      name = "_at_envelop_slash_parser-cache";
+      packageName = "@envelop/parser-cache";
+      version = "4.3.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@envelop/parser-cache/-/parser-cache-4.3.1.tgz";
+        sha512 = "IqerCVjvVTiGvSZ8qSpdEc55hhiuekufJd0+ldWtyMPznhMaYOzpLifFUhjhhD7004eJM17n9vjJQFa7fIGz8Q==";
+      };
+    };
+    "@envelop/types-2.2.0" = {
+      name = "_at_envelop_slash_types";
+      packageName = "@envelop/types";
+      version = "2.2.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@envelop/types/-/types-2.2.0.tgz";
+        sha512 = "Lghvfs0kh53G5mUKpCMlB/FhHh3O8SSR4hewB7JyE9hOEu/9h/6u+GHH/OEgdaRHky1Sae5Jf4grO+h21ka4ig==";
+      };
+    };
+    "@envelop/validation-cache-4.3.1" = {
+      name = "_at_envelop_slash_validation-cache";
+      packageName = "@envelop/validation-cache";
+      version = "4.3.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@envelop/validation-cache/-/validation-cache-4.3.1.tgz";
+        sha512 = "lmtu9idhdWqbYkcFoFsL1ED4y38DLvj6EDEwE9tULXWuZm4WWmlNQAmKHAwB1d3kGVQAMtxM59crkOOJGRBgHQ==";
+      };
+    };
     "@eslint/eslintrc-0.4.3" = {
       name = "_at_eslint_slash_eslintrc";
       packageName = "@eslint/eslintrc";
@@ -3910,13 +3955,13 @@ let
         sha512 = "IuR2SB2MnC2ztA/XeTMTfWcA0Wy7ZH5u+nDkDNLAdX+AaSyDnsQS35sCmHqG0VOGTl7rzoyBWLCKGwSJplgtwg==";
       };
     };
-    "@graphql-tools/batch-execute-8.4.4" = {
+    "@graphql-tools/batch-execute-8.4.5" = {
       name = "_at_graphql-tools_slash_batch-execute";
       packageName = "@graphql-tools/batch-execute";
-      version = "8.4.4";
+      version = "8.4.5";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@graphql-tools/batch-execute/-/batch-execute-8.4.4.tgz";
-        sha512 = "5B3srfrNh7qqaH4FWysiZXPDVD7snwM+qsW3Bkq8M0iRAZVUb3P9o23xJbBwS32g678TuCjKy113K0PSqHyeCw==";
+        url = "https://registry.npmjs.org/@graphql-tools/batch-execute/-/batch-execute-8.4.5.tgz";
+        sha512 = "wx2bK3EZ5XSF/jXCQyx/IAucHxCbcQpNNE3wlIxrymZkGSVnwdz0xBfefsn17smImNXGaXgQ+pE7gPDCKmeGrw==";
       };
     };
     "@graphql-tools/delegate-7.1.5" = {
@@ -3928,13 +3973,13 @@ let
         sha512 = "bQu+hDd37e+FZ0CQGEEczmRSfQRnnXeUxI/0miDV+NV/zCbEdIJj5tYFNrKT03W6wgdqx8U06d8L23LxvGri/g==";
       };
     };
-    "@graphql-tools/delegate-8.7.4" = {
+    "@graphql-tools/delegate-8.7.6" = {
       name = "_at_graphql-tools_slash_delegate";
       packageName = "@graphql-tools/delegate";
-      version = "8.7.4";
+      version = "8.7.6";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@graphql-tools/delegate/-/delegate-8.7.4.tgz";
-        sha512 = "OXdIHRqqUDFvBebSZ/MQAvQOJ1Kvl7gjD78ClG4bPts6qDfFHwzlX0V8QESFCo8H67VDRzB4nnqlDyOIzjVNlQ==";
+        url = "https://registry.npmjs.org/@graphql-tools/delegate/-/delegate-8.7.6.tgz";
+        sha512 = "x/dJzgocSANk4Tw6kaASn2aSTJpYvQoLsOSH2fVgnjiaDJkidwctbb5rpbEs6n+WjNB2gW/ldyHTdEbNREJjsw==";
       };
     };
     "@graphql-tools/graphql-file-loader-6.2.7" = {
@@ -3946,22 +3991,22 @@ let
         sha512 = "5k2SNz0W87tDcymhEMZMkd6/vs6QawDyjQXWtqkuLTBF3vxjxPD1I4dwHoxgWPIjjANhXybvulD7E+St/7s9TQ==";
       };
     };
-    "@graphql-tools/graphql-file-loader-7.3.9" = {
+    "@graphql-tools/graphql-file-loader-7.3.10" = {
       name = "_at_graphql-tools_slash_graphql-file-loader";
       packageName = "@graphql-tools/graphql-file-loader";
-      version = "7.3.9";
+      version = "7.3.10";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@graphql-tools/graphql-file-loader/-/graphql-file-loader-7.3.9.tgz";
-        sha512 = "jCc4X6+PFVQlhpd+bvHxfldteYrzWvoYDNy+dzPgw3O/NYtjJ/B1wH6X2L4wXI+CDlKEdUKSEe+Dk6j9gmaItw==";
+        url = "https://registry.npmjs.org/@graphql-tools/graphql-file-loader/-/graphql-file-loader-7.3.10.tgz";
+        sha512 = "IkhBU3ho+LL9hKSwiBX/of0zIkq/T1Z3Cd8v2COZAsq1qfg07s1xJUA+gZYZPkxcaa12ThUxyNGf5SuF6T7uZA==";
       };
     };
-    "@graphql-tools/import-6.6.11" = {
+    "@graphql-tools/import-6.6.12" = {
       name = "_at_graphql-tools_slash_import";
       packageName = "@graphql-tools/import";
-      version = "6.6.11";
+      version = "6.6.12";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@graphql-tools/import/-/import-6.6.11.tgz";
-        sha512 = "lKIRTsDxqdzrJtEOnqW4pr73/QRbGhyc37xewz4EvCYoUk6FEwqilEZIrkChmdQFjOV9BnwxFCp8KaS0P+qU4A==";
+        url = "https://registry.npmjs.org/@graphql-tools/import/-/import-6.6.12.tgz";
+        sha512 = "M0detzy3ihJGJbo7MZ6j02198o2nBhiY2MpnWEMRtUMgmZgz5ZTctK3lIxMsd+6LU96m+mc1i2MNIruTHQ6czw==";
       };
     };
     "@graphql-tools/json-file-loader-6.2.6" = {
@@ -3973,13 +4018,13 @@ let
         sha512 = "CnfwBSY5926zyb6fkDBHnlTblHnHI4hoBALFYXnrg0Ev4yWU8B04DZl/pBRUc459VNgO2x8/mxGIZj2hPJG1EA==";
       };
     };
-    "@graphql-tools/json-file-loader-7.3.9" = {
+    "@graphql-tools/json-file-loader-7.3.10" = {
       name = "_at_graphql-tools_slash_json-file-loader";
       packageName = "@graphql-tools/json-file-loader";
-      version = "7.3.9";
+      version = "7.3.10";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@graphql-tools/json-file-loader/-/json-file-loader-7.3.9.tgz";
-        sha512 = "yLX5ADmT4m8hZvgsh9zjvcfS0ijrh3C/TNroRt81thN2nFMYmglRbxmOZgHXnT5DnL8v/BiqmlVpiq4cWEeJcw==";
+        url = "https://registry.npmjs.org/@graphql-tools/json-file-loader/-/json-file-loader-7.3.10.tgz";
+        sha512 = "wLWv0NWRJm3YG1uKkGU4dFTiw8vy6iLxsSCW6ud8f87AfEIG07vS6w2598c1kB1UlTAGqWQYG3HyJ65cjFripA==";
       };
     };
     "@graphql-tools/load-6.2.4" = {
@@ -3991,13 +4036,13 @@ let
         sha512 = "FlQC50VELwRxoWUbJMMMs5gG0Dl8BaQYMrXUHTsxwqR7UmksUYnysC21rdousvs6jVZ7pf4unZfZFtBjz+8Edg==";
       };
     };
-    "@graphql-tools/load-7.5.8" = {
+    "@graphql-tools/load-7.5.9" = {
       name = "_at_graphql-tools_slash_load";
       packageName = "@graphql-tools/load";
-      version = "7.5.8";
+      version = "7.5.9";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@graphql-tools/load/-/load-7.5.8.tgz";
-        sha512 = "+kQ7aT9GEuBmiGQlGsFU5f2e1A0hMbwCePzHYOvHR5BF8soJeToWZLiIC2hJf6z06aco+LC9x/os+6p9U9+7iQ==";
+        url = "https://registry.npmjs.org/@graphql-tools/load/-/load-7.5.9.tgz";
+        sha512 = "khm1v76ZZseptpweCQ1SIUWi8Y17VCWKTFmKNGkaCDtFEOrwPH6B8u+/J3xS5J+ltQc9FoomMpn6ZELUOqq1dg==";
       };
     };
     "@graphql-tools/merge-6.2.17" = {
@@ -4009,13 +4054,13 @@ let
         sha512 = "G5YrOew39fZf16VIrc49q3c8dBqQDD0ax5LYPiNja00xsXDi0T9zsEWVt06ApjtSdSF6HDddlu5S12QjeN8Tow==";
       };
     };
-    "@graphql-tools/merge-8.2.8" = {
+    "@graphql-tools/merge-8.2.9" = {
       name = "_at_graphql-tools_slash_merge";
       packageName = "@graphql-tools/merge";
-      version = "8.2.8";
+      version = "8.2.9";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@graphql-tools/merge/-/merge-8.2.8.tgz";
-        sha512 = "e4kpzgEIlA0sC0NjJlMwUL73Iz/HoP2OgAUReDDsupvWCqW3PMxjNoviS8xmcklVnv1w8Vmr8U2tao+x40ypLA==";
+        url = "https://registry.npmjs.org/@graphql-tools/merge/-/merge-8.2.9.tgz";
+        sha512 = "mHRrqMc1NTL6MALBQK1DmAzSxJIKoaCaW7ZCk5bRGzVj/MNQz3OsqlDb/+t9/ONT0V+WI/uxBFsrLMwa4p6L7A==";
       };
     };
     "@graphql-tools/schema-7.1.5" = {
@@ -4027,13 +4072,13 @@ let
         sha512 = "uyn3HSNSckf4mvQSq0Q07CPaVZMNFCYEVxroApOaw802m9DcZPgf9XVPy/gda5GWj9AhbijfRYVTZQgHnJ4CXA==";
       };
     };
-    "@graphql-tools/schema-8.3.8" = {
+    "@graphql-tools/schema-8.3.9" = {
       name = "_at_graphql-tools_slash_schema";
       packageName = "@graphql-tools/schema";
-      version = "8.3.8";
+      version = "8.3.9";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@graphql-tools/schema/-/schema-8.3.8.tgz";
-        sha512 = "Bba60ali4fLOKJz/Kk39RcBrDUBtu0Wy7pjpIOmFIKQKwUBNNB0eAmfpvrjnFhRAVdO2kOkPpc8DQY+SCG+lWw==";
+        url = "https://registry.npmjs.org/@graphql-tools/schema/-/schema-8.3.9.tgz";
+        sha512 = "9YFCzn0sYAGTWhZrVYY/neK5cie3s0dNm7Qq38tkhOh2ME5BtHW/8ZIq+UrLGKsBYwa+Qjb/UojGWUm2yG/z6Q==";
       };
     };
     "@graphql-tools/url-loader-6.10.1" = {
@@ -4045,13 +4090,13 @@ let
         sha512 = "DSDrbhQIv7fheQ60pfDpGD256ixUQIR6Hhf9Z5bRjVkXOCvO5XrkwoWLiU7iHL81GB1r0Ba31bf+sl+D4nyyfw==";
       };
     };
-    "@graphql-tools/url-loader-7.9.11" = {
+    "@graphql-tools/url-loader-7.9.13" = {
       name = "_at_graphql-tools_slash_url-loader";
       packageName = "@graphql-tools/url-loader";
-      version = "7.9.11";
+      version = "7.9.13";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@graphql-tools/url-loader/-/url-loader-7.9.11.tgz";
-        sha512 = "janH0mhUxIsttEFwjtFIDAsfQwf1A2f9qKrvBIljF1Gcr/IWVH2DB7HfaQ5jIQrxaKv2wD3VHuU+/vMz+hpyOw==";
+        url = "https://registry.npmjs.org/@graphql-tools/url-loader/-/url-loader-7.9.13.tgz";
+        sha512 = "AeLCLhUyXt2Owt624v0/xjGBvBrYJLWhdNm5LJLcWrMxRoEq16B+E5/JOq3aXruDAaq3VmINjnRMM1As+FphSg==";
       };
     };
     "@graphql-tools/utils-6.2.4" = {
@@ -4081,13 +4126,13 @@ let
         sha512 = "gzkavMOgbhnwkHJYg32Adv6f+LxjbQmmbdD5Hty0+CWxvaiuJq+nU6tzb/7VSU4cwhbNLx/lGu2jbCPEW1McZQ==";
       };
     };
-    "@graphql-tools/utils-8.6.7" = {
+    "@graphql-tools/utils-8.6.8" = {
       name = "_at_graphql-tools_slash_utils";
       packageName = "@graphql-tools/utils";
-      version = "8.6.7";
+      version = "8.6.8";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@graphql-tools/utils/-/utils-8.6.7.tgz";
-        sha512 = "Qi3EN95Rt3hb8CyDKpPKFWOPrnc00P18cpVTXEgtKxetSP39beJBeEEtLB0R53eP/6IolsyTZOTgkET1EaERaw==";
+        url = "https://registry.npmjs.org/@graphql-tools/utils/-/utils-8.6.8.tgz";
+        sha512 = "EdUUeKi/wp/UvuknyINpQ/uXDqTM3qxPPPDIq5RpfW0zQOeCvbZcx8xHoMox0TYKvKtg3zoB7aprUtoW+iZLxw==";
       };
     };
     "@graphql-tools/wrap-7.0.8" = {
@@ -4099,13 +4144,49 @@ let
         sha512 = "1NDUymworsOlb53Qfh7fonDi2STvqCtbeE68ntKY9K/Ju/be2ZNxrFSbrBHwnxWcN9PjISNnLcAyJ1L5tCUyhg==";
       };
     };
-    "@graphql-tools/wrap-8.4.13" = {
+    "@graphql-tools/wrap-8.4.15" = {
       name = "_at_graphql-tools_slash_wrap";
       packageName = "@graphql-tools/wrap";
-      version = "8.4.13";
+      version = "8.4.15";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@graphql-tools/wrap/-/wrap-8.4.13.tgz";
-        sha512 = "q0Fa0CVgcaqm4FI4GXAVLjz8TQaF6lpFOm/rlgEkMzW9wFY/ZvDs+K3fVh9BgNvpudJArnVzAZgl2+FHNdY9CA==";
+        url = "https://registry.npmjs.org/@graphql-tools/wrap/-/wrap-8.4.15.tgz";
+        sha512 = "O3a3IP2yDWqR+B+WtAodiLx166ylGWLuM86upQfZGyJgjhIGqVAEqKIZbE/FyvHUpSiuVpcKwDgwtfCV/s1qNQ==";
+      };
+    };
+    "@graphql-typed-document-node/core-3.1.1" = {
+      name = "_at_graphql-typed-document-node_slash_core";
+      packageName = "@graphql-typed-document-node/core";
+      version = "3.1.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@graphql-typed-document-node/core/-/core-3.1.1.tgz";
+        sha512 = "NQ17ii0rK1b34VZonlmT2QMJFI70m0TRwbknO/ihlbatXyaktDhN/98vBiUU6kNBPljqGqyIrl2T4nY2RpFANg==";
+      };
+    };
+    "@graphql-yoga/common-2.3.0" = {
+      name = "_at_graphql-yoga_slash_common";
+      packageName = "@graphql-yoga/common";
+      version = "2.3.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@graphql-yoga/common/-/common-2.3.0.tgz";
+        sha512 = "EPKK97953c8E1FiaLHMMGqLKtoAN5H9qHr0AiAzMlruJHn0JcbMf2qFTUXklCsuk6UEwNtxeHX42zim11O/E1g==";
+      };
+    };
+    "@graphql-yoga/node-2.3.0" = {
+      name = "_at_graphql-yoga_slash_node";
+      packageName = "@graphql-yoga/node";
+      version = "2.3.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@graphql-yoga/node/-/node-2.3.0.tgz";
+        sha512 = "uofEmKIDYthJuCcdhbgU0VW5i2cCqZVKIiEW/xbwvCOBJt439k46D+M6youiQYJ1miaA/m0btbuZ1sAo/TLjdQ==";
+      };
+    };
+    "@graphql-yoga/subscription-2.0.0" = {
+      name = "_at_graphql-yoga_slash_subscription";
+      packageName = "@graphql-yoga/subscription";
+      version = "2.0.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@graphql-yoga/subscription/-/subscription-2.0.0.tgz";
+        sha512 = "HlG+gIddjIP3/BDrMZymdzmzDjNdYuSGMxx6+1JA83gAEVRDR4yOoT4QeNKYqRhLK9xca/Hxp1PfBpquSa244Q==";
       };
     };
     "@grpc/grpc-js-1.5.10" = {
@@ -4144,6 +4225,15 @@ let
         sha512 = "9+89Ne1K8F9u86T+l1yIV2DS+dWHYVK61SsDZN4MFTFehOOaJ4rHxa1cW8Lwdn2/6tOx7N3+SY/vfcjztOHopA==";
       };
     };
+    "@grpc/grpc-js-1.6.4" = {
+      name = "_at_grpc_slash_grpc-js";
+      packageName = "@grpc/grpc-js";
+      version = "1.6.4";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@grpc/grpc-js/-/grpc-js-1.6.4.tgz";
+        sha512 = "Jqq8t3ylPLPK4XXnYPj2uuESirRCAaQ0//GxRLPK6Xq2TBHb2DlmSzJUh15a6R4uUIjBwA8wI69JuKleZXz4jQ==";
+      };
+    };
     "@grpc/proto-loader-0.6.9" = {
       name = "_at_grpc_slash_proto-loader";
       packageName = "@grpc/proto-loader";
@@ -7771,6 +7861,15 @@ let
         sha512 = "feQEZlyBvQsbT/fvpJ4jJ5OLGaUPpnskHYDsY8DGpPymN+HUeDQrqkBEbbKRwMKidFTI2cxk2kJNNTnvdS9jyw==";
       };
     };
+    "@repeaterjs/repeater-3.0.4" = {
+      name = "_at_repeaterjs_slash_repeater";
+      packageName = "@repeaterjs/repeater";
+      version = "3.0.4";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@repeaterjs/repeater/-/repeater-3.0.4.tgz";
+        sha512 = "AW8PKd6iX3vAZ0vA43nOUOnbq/X5ihgU+mSXXqunMkeQADGiqw/PY0JNeYtD5sr0PAy51YPgAPbDoeapv9r8WA==";
+      };
+    };
     "@request/api-0.6.0" = {
       name = "_at_request_slash_api";
       packageName = "@request/api";
@@ -10021,13 +10120,13 @@ let
         sha512 = "XCph0RiiqFGetukCTC3KVnY1jwLcZ84illFRMbyFzCcWl90B/76ew0tSqF46oBhnLC4obNDG7dMO0JfTN0MgMQ==";
       };
     };
-    "@types/webpack-env-1.16.3" = {
+    "@types/webpack-env-1.16.4" = {
       name = "_at_types_slash_webpack-env";
       packageName = "@types/webpack-env";
-      version = "1.16.3";
+      version = "1.16.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@types/webpack-env/-/webpack-env-1.16.3.tgz";
-        sha512 = "9gtOPPkfyNoEqCQgx4qJKkuNm/x0R2hKR7fdl7zvTJyHnIisuE/LfvXOsYWL0o3qq6uiBnKZNNNzi3l0y/X+xw==";
+        url = "https://registry.npmjs.org/@types/webpack-env/-/webpack-env-1.16.4.tgz";
+        sha512 = "llS8qveOUX3wxHnSykP5hlYFFuMfJ9p5JvIyCiBgp7WTfl6K5ZcyHj8r8JsN/J6QODkAsRRCLIcTuOCu8etkUw==";
       };
     };
     "@types/webpack-sources-3.2.0" = {
@@ -10048,15 +10147,6 @@ let
         sha512 = "B5m9aq7cbbD/5/jThEr33nUY8WEfVi6A2YKCTOvw5Ldy7mtsOkqRvGjnzy6g7iMMDsgu7xREuCzqATLDLQVKcQ==";
       };
     };
-    "@types/websocket-1.0.5" = {
-      name = "_at_types_slash_websocket";
-      packageName = "@types/websocket";
-      version = "1.0.5";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/@types/websocket/-/websocket-1.0.5.tgz";
-        sha512 = "NbsqiNX9CnEfC1Z0Vf4mE1SgAJ07JnRYcNex7AJ9zAVzmiGHmjKFEk7O4TJIsgv2B1sLEb6owKFZrACwdYngsQ==";
-      };
-    };
     "@types/whatwg-url-8.2.1" = {
       name = "_at_types_slash_whatwg-url";
       packageName = "@types/whatwg-url";
@@ -12955,6 +13045,15 @@ let
         sha512 = "iUw+oDwK0fgNpvveEsdQ0Ase6IIKztBJU2U0E9MzszMfmVVUyv1QJhS2ITW9ZCqx8dktAxVAjWWkKehuZE8OPg==";
       };
     };
+    "archiver-5.3.1" = {
+      name = "archiver";
+      packageName = "archiver";
+      version = "5.3.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/archiver/-/archiver-5.3.1.tgz";
+        sha512 = "8KyabkmbYrH+9ibcTScQ1xCJC/CGcugdVIwB+53f5sZziXgwUh3iXlAlANMxcZyDEfTHMe6+Z5FofV8nopXP7w==";
+      };
+    };
     "archiver-utils-2.1.0" = {
       name = "archiver-utils";
       packageName = "archiver-utils";
@@ -14305,6 +14404,15 @@ let
         sha512 = "WuMPBkE2b0hGRcF4oYw9zhjG0PC20lFKHT5FS8PXgZgu4GK8adQ8oIK0wBYPjq3F6b+VNdhDWSy3R7a6K+ENOQ==";
       };
     };
+    "aws-sdk-2.1116.0" = {
+      name = "aws-sdk";
+      packageName = "aws-sdk";
+      version = "2.1116.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/aws-sdk/-/aws-sdk-2.1116.0.tgz";
+        sha512 = "36JFrxPPh/fRQWsgGrZZbzTxRu7dq4KyCKKXPxgVMXylEJsG/KEAVMB1f3eq4PiI5eGxYrpt2OkKoMQZQZLjPA==";
+      };
+    };
     "aws-sign2-0.6.0" = {
       name = "aws-sign2";
       packageName = "aws-sign2";
@@ -23577,15 +23685,6 @@ let
         sha512 = "eyTcpKOcamdhWJXj56DpQMo1ylSQpcGtGKXcU0Tb97+K56/CF5amAqqqNj0+KvA0iw2ynxtHWFsPDSClCxe48w==";
       };
     };
-    "date-format-4.0.6" = {
-      name = "date-format";
-      packageName = "date-format";
-      version = "4.0.6";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/date-format/-/date-format-4.0.6.tgz";
-        sha512 = "B9vvg5rHuQ8cbUXE/RMWMyX2YA5TecT3jKF5fLtGNlzPlU7zblSPmAm2OImDbWL+LDOQ6pUm+4LOFz+ywS41Zw==";
-      };
-    };
     "date-format-4.0.7" = {
       name = "date-format";
       packageName = "date-format";
@@ -24945,13 +25044,13 @@ let
         sha512 = "IayShXAgj/QMXgB0IWmKx+rOPuGMhqm5w6jvFxmVenXKIzRqTAAsbBPT3kWQeGANj3jGgvcvv4yK6SxqYmikgw==";
       };
     };
-    "diff2html-3.4.16" = {
+    "diff2html-3.4.17" = {
       name = "diff2html";
       packageName = "diff2html";
-      version = "3.4.16";
+      version = "3.4.17";
       src = fetchurl {
-        url = "https://registry.npmjs.org/diff2html/-/diff2html-3.4.16.tgz";
-        sha512 = "KfkvEoZTJertjoGPYFLn8n0yRdvzJcHvFJpJwbIxUlHU9x6qqhRZEM+TlgtU09jdLqRZAQyWFoxPiP6HeT2IYA==";
+        url = "https://registry.npmjs.org/diff2html/-/diff2html-3.4.17.tgz";
+        sha512 = "B/H+iLRHTsRl2Ffs/7tYJ0Rg4uisXe83inIdNE8trXY83Wn7OCTslJNP7fyaUpSsLbRIzPSNgT7LqFNiIQlDyg==";
       };
     };
     "diff3-0.0.3" = {
@@ -26034,24 +26133,6 @@ let
         sha512 = "WvaW1EgRinDQ61khHFZfx30rkPQG5ItaOT0wrI7iJv9A3SbghriQGfZQfHZs25fWLBe6/vkv05LOqg6aDw6Wzw==";
       };
     };
-    "electron-to-chromium-1.4.108" = {
-      name = "electron-to-chromium";
-      packageName = "electron-to-chromium";
-      version = "1.4.108";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.4.108.tgz";
-        sha512 = "/36KkMuL6+WTrodVlOjtHhH9Ro7BgRaQrh0bfKckwDtdRSjTBuZCOddeXxzK1PkwphoeTxGUFVT9xnmvQ7xEdw==";
-      };
-    };
-    "electron-to-chromium-1.4.109" = {
-      name = "electron-to-chromium";
-      packageName = "electron-to-chromium";
-      version = "1.4.109";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.4.109.tgz";
-        sha512 = "LCF+Oqs2Oqwf8M3oc8T59Wi9C0xpL1qVyqIR6bPTCl8uPvln7G184L39tO4SE4Dyg/Kp1RjAz//BKMvi0uvw4w==";
-      };
-    };
     "electron-to-chromium-1.4.110" = {
       name = "electron-to-chromium";
       packageName = "electron-to-chromium";
@@ -29015,6 +29096,15 @@ let
         sha512 = "5rOQWkBVz3FnYWTi/ELZmq4CoK1Pb+xKNZWuJRsOwo0+8DrP43CrWJtyLVvb5U7z7ggE5llahfDbLjaVNzXVJQ==";
       };
     };
+    "fecha-4.2.3" = {
+      name = "fecha";
+      packageName = "fecha";
+      version = "4.2.3";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/fecha/-/fecha-4.2.3.tgz";
+        sha512 = "OP2IUU6HeYKJi3i0z4A19kHMQoLVs4Hc+DPqqxI2h/DPZHTm/vjsfC6P0b4jCMy14XizLBqvndQ+UilD7707Jw==";
+      };
+    };
     "fetch-blob-3.1.5" = {
       name = "fetch-blob";
       packageName = "fetch-blob";
@@ -32058,6 +32148,15 @@ let
         sha512 = "mxP1gmk5Bg72biHUgH7RYAQAjqX16/e5npGYPeBScspNYdwxqK87PDkZADy3p26dlOnbZN3G7tP06xzASKb7/g==";
       };
     };
+    "goldengate-11.2.1" = {
+      name = "goldengate";
+      packageName = "goldengate";
+      version = "11.2.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/goldengate/-/goldengate-11.2.1.tgz";
+        sha512 = "v0REhYrm8fUJMvDAGzYhymB3R9BqTEulUcD740zNEsH2umNc9Jv+RI4sXGygIXUtUi9FSlBrO4udVerBoRMBLQ==";
+      };
+    };
     "gonzales-pe-4.3.0" = {
       name = "gonzales-pe";
       packageName = "gonzales-pe";
@@ -32481,15 +32580,6 @@ let
         sha512 = "Wci5MbrQj+6d7rfvbORrA9uDlfMysBWYaG49ST5TKylNaXYFf3ixFOa74iM1KtM9eidosUbI3E1JlWi0JaidJA==";
       };
     };
-    "graphql-sse-1.2.0" = {
-      name = "graphql-sse";
-      packageName = "graphql-sse";
-      version = "1.2.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/graphql-sse/-/graphql-sse-1.2.0.tgz";
-        sha512 = "W6XLGLqmwSDUzyUF8dcEPwNmhYe8g90P+wWETZ+6cmk/2kS3zJ1SXgeglWQ2tFKC/FXrc68hTHdHdmLjetJn+Q==";
-      };
-    };
     "graphql-subscriptions-1.2.1" = {
       name = "graphql-subscriptions";
       packageName = "graphql-subscriptions";
@@ -42283,15 +42373,6 @@ let
         sha512 = "Mc8jNuSFImQUIateBFwdOQcmC6Q5maU0VVvdC2R6XMb66/VnT+7WS4D/0EeNMZu1YODmJe5NIn2XftCzEocUgw==";
       };
     };
-    "log4js-6.4.4" = {
-      name = "log4js";
-      packageName = "log4js";
-      version = "6.4.4";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/log4js/-/log4js-6.4.4.tgz";
-        sha512 = "ncaWPsuw9Vl1CKA406hVnJLGQKy1OHx6buk8J4rE2lVW+NW5Y82G5/DIloO7NkqLOUtNPEANaWC1kZYVjXssPw==";
-      };
-    };
     "log4js-6.4.5" = {
       name = "log4js";
       packageName = "log4js";
@@ -63618,15 +63699,6 @@ let
         sha512 = "OG79qm3AujAM9ImoqgWEY1xG4HX+Lw+yY6qZj9R1K2mhF5bEmQ849wvrb+4vt4jLMLzwXttJlQbOdPOQVRv7DQ==";
       };
     };
-    "streamroller-3.0.6" = {
-      name = "streamroller";
-      packageName = "streamroller";
-      version = "3.0.6";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/streamroller/-/streamroller-3.0.6.tgz";
-        sha512 = "Qz32plKq/MZywYyhEatxyYc8vs994Gz0Hu2MSYXXLD233UyPeIeRBZARIIGwFer4Mdb8r3Y2UqKkgyDghM6QCg==";
-      };
-    };
     "streamroller-3.0.7" = {
       name = "streamroller";
       packageName = "streamroller";
@@ -64464,15 +64536,6 @@ let
         sha512 = "cVqd/URpp7si1HWu5YqQ3vqQkjuolAwHypY1B4itPlS71/lsf6TQPZ2Y0ijT22EYVkvH5ove9JFJf4u7VGPuZw==";
       };
     };
-    "subscriptions-transport-ws-0.11.0" = {
-      name = "subscriptions-transport-ws";
-      packageName = "subscriptions-transport-ws";
-      version = "0.11.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/subscriptions-transport-ws/-/subscriptions-transport-ws-0.11.0.tgz";
-        sha512 = "8D4C6DIH5tGiAIpp5I0wD/xRlNiZAPGHygzCe7VzyzUoxHtawzjNAY9SUTXU05/EY2NMY9/9GF0ycizkXr1CWQ==";
-      };
-    };
     "subscriptions-transport-ws-0.9.18" = {
       name = "subscriptions-transport-ws";
       packageName = "subscriptions-transport-ws";
@@ -66166,6 +66229,15 @@ let
         sha512 = "pkY1fj1cKHb2seWDy0B16HeWyczlJA9/WW3u3c4z/NiWDsO3DOU5D7nhTLE9CF0yXv/QZFY7sEJmj24dK+Rrqw==";
       };
     };
+    "tiny-lru-7.0.6" = {
+      name = "tiny-lru";
+      packageName = "tiny-lru";
+      version = "7.0.6";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/tiny-lru/-/tiny-lru-7.0.6.tgz";
+        sha512 = "zNYO0Kvgn5rXzWpL0y3RS09sMK67eGaQj9805jlK9G6pSadfriTczzLHFXa/xcW4mIRfmlB9HyQ/+SgL0V1uow==";
+      };
+    };
     "tiny-queue-0.2.1" = {
       name = "tiny-queue";
       packageName = "tiny-queue";
@@ -73845,15 +73917,6 @@ let
         sha512 = "r3vXyErRCYJ7wg28yvBY5VSoAF8ZvlcW9/BwUzEtUsjvX/DKs24dIkuwjtuprwJJHsbyUbLApepYTR1BN4uHrg==";
       };
     };
-    "yaml-2.0.0" = {
-      name = "yaml";
-      packageName = "yaml";
-      version = "2.0.0";
-      src = fetchurl {
-        url = "https://registry.npmjs.org/yaml/-/yaml-2.0.0.tgz";
-        sha512 = "JbfdlHKGP2Ik9IHylzWlGd4pPK++EU46/IxMykphS2ZKw7a7h+dHNmcXObLgpRDriBY+rpWslldikckX8oruWQ==";
-      };
-    };
     "yaml-2.0.0-10" = {
       name = "yaml";
       packageName = "yaml";
@@ -73872,6 +73935,15 @@ let
         sha512 = "5kGSQrzDyjCk0BLuFfjkoUE9vYcoyrwZIZ+GnpOSM9vhkvPjItYiWJ1jpRSo0aU4QmsoNrFwDT4O7XS2UGcBQg==";
       };
     };
+    "yaml-2.0.1" = {
+      name = "yaml";
+      packageName = "yaml";
+      version = "2.0.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/yaml/-/yaml-2.0.1.tgz";
+        sha512 = "1NpAYQ3wjzIlMs0mgdBmYzLkFgWBIWrzYVDYfrixhoFNNgJ444/jT2kUT2sicRbJES3oQYRZugjB6Ro8SjKeFg==";
+      };
+    };
     "yaml-ast-parser-0.0.43" = {
       name = "yaml-ast-parser";
       packageName = "yaml-ast-parser";
@@ -77485,7 +77557,7 @@ in
       sources."cross-spawn-7.0.3"
       sources."deepmerge-4.2.2"
       sources."defaults-1.0.3"
-      sources."electron-to-chromium-1.4.108"
+      sources."electron-to-chromium-1.4.110"
       sources."emoji-regex-8.0.0"
       sources."end-of-stream-1.4.4"
       sources."enhanced-resolve-5.9.3"
@@ -78595,7 +78667,7 @@ in
       sources."easy-stack-1.0.1"
       sources."ee-first-1.1.1"
       sources."ejs-3.1.6"
-      sources."electron-to-chromium-1.4.108"
+      sources."electron-to-chromium-1.4.110"
       sources."emoji-regex-8.0.0"
       sources."encodeurl-1.0.2"
       sources."end-of-stream-1.4.4"
@@ -80052,7 +80124,7 @@ in
       sources."convert-source-map-1.8.0"
       sources."debug-4.3.4"
       sources."ejs-3.1.6"
-      sources."electron-to-chromium-1.4.109"
+      sources."electron-to-chromium-1.4.110"
       sources."ensure-posix-path-1.1.1"
       sources."escalade-3.1.1"
       sources."escape-string-regexp-1.0.5"
@@ -80429,7 +80501,7 @@ in
     dependencies = [
       sources."browserslist-4.20.2"
       sources."caniuse-lite-1.0.30001332"
-      sources."electron-to-chromium-1.4.109"
+      sources."electron-to-chromium-1.4.110"
       sources."escalade-3.1.1"
       sources."fraction.js-4.2.0"
       sources."node-releases-2.0.3"
@@ -81083,10 +81155,10 @@ in
   balanceofsatoshis = nodeEnv.buildNodePackage {
     name = "balanceofsatoshis";
     packageName = "balanceofsatoshis";
-    version = "12.0.2";
+    version = "12.1.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/balanceofsatoshis/-/balanceofsatoshis-12.0.2.tgz";
-      sha512 = "YzXz0nkJwtYAeRiO6Q/17AR7v4Q9IGKGYybC2fhdtMw07tlf9fdSvfumxsfhnSYKHoasEznj9RghaSyrFchQyg==";
+      url = "https://registry.npmjs.org/balanceofsatoshis/-/balanceofsatoshis-12.1.0.tgz";
+      sha512 = "Kj7bXqIw9oe3zvDKSyfkqRG+5rVMUU91QEYBCf1EybHwGOyKZi3QO7rdf4M5QMM/D1wHsxyWE5h6J6mCoDitdw==";
     };
     dependencies = [
       (sources."@alexbosworth/caporal-1.4.4" // {
@@ -81113,7 +81185,7 @@ in
       sources."@colors/colors-1.5.0"
       sources."@dabh/diagnostics-2.0.3"
       sources."@grammyjs/types-2.6.0"
-      sources."@grpc/grpc-js-1.6.1"
+      sources."@grpc/grpc-js-1.6.4"
       sources."@grpc/proto-loader-0.6.9"
       sources."@handsontable/formulajs-2.0.2"
       sources."@mitmaro/errors-1.0.0"
@@ -81143,7 +81215,7 @@ in
       sources."@types/request-2.48.8"
       sources."@types/serve-static-1.13.10"
       sources."@types/tough-cookie-4.0.2"
-      sources."@types/ws-8.5.3"
+      sources."@types/ws-8.5.2"
       sources."abort-controller-3.0.0"
       sources."accepts-1.3.8"
       (sources."agent-base-6.0.2" // {
@@ -81318,17 +81390,7 @@ in
           sources."ini-2.0.0"
         ];
       })
-      (sources."goldengate-11.1.1" // {
-        dependencies = [
-          sources."bolt07-1.8.0"
-          (sources."invoices-2.0.4" // {
-            dependencies = [
-              sources."tiny-secp256k1-2.2.0"
-            ];
-          })
-          sources."ln-service-53.10.0"
-        ];
-      })
+      sources."goldengate-11.2.1"
       sources."got-9.6.0"
       sources."graceful-fs-4.2.10"
       (sources."grammy-1.7.3" // {
@@ -81378,12 +81440,13 @@ in
           sources."restore-cursor-3.1.0"
           sources."supports-color-7.2.0"
           sources."tmp-0.0.33"
-          sources."type-fest-0.21.3"
         ];
       })
-      (sources."invoices-2.0.5" // {
+      (sources."invoices-2.0.4" // {
         dependencies = [
-          sources."bolt09-0.2.2"
+          sources."bolt07-1.8.0"
+          sources."tiny-secp256k1-2.2.0"
+          sources."uint8array-tools-0.0.6"
         ];
       })
       sources."ip-1.1.5"
@@ -81419,33 +81482,29 @@ in
       sources."kind-of-6.0.3"
       sources."kuler-2.0.0"
       sources."latest-version-5.1.0"
-      (sources."lightning-5.9.0" // {
+      (sources."lightning-5.8.2" // {
         dependencies = [
-          sources."@types/node-17.0.23"
+          sources."@grpc/grpc-js-1.5.7"
+          sources."@types/node-17.0.21"
           sources."asyncjs-util-1.2.8"
           sources."body-parser-1.19.2"
           sources."bolt07-1.8.0"
           sources."bolt09-0.2.2"
           sources."depd-1.1.2"
           sources."http-errors-1.8.1"
-          (sources."invoices-2.0.4" // {
-            dependencies = [
-              sources."bolt09-0.2.1"
-              sources."tiny-secp256k1-2.2.0"
-            ];
-          })
           sources."on-finished-2.3.0"
           sources."psbt-2.0.0"
           sources."qs-6.9.7"
           sources."raw-body-2.4.3"
           sources."statuses-1.5.0"
+          sources."type-fest-2.12.0"
         ];
       })
       (sources."ln-accounting-5.0.6" // {
         dependencies = [
           sources."@grpc/grpc-js-1.5.7"
-          sources."@types/node-17.0.21"
-          sources."@types/ws-8.5.2"
+          sources."@types/node-17.0.23"
+          sources."@types/ws-8.5.3"
           sources."body-parser-1.19.2"
           sources."bolt07-1.8.0"
           sources."bolt09-0.2.2"
@@ -81457,53 +81516,51 @@ in
             ];
           })
           sources."http-errors-1.8.1"
-          sources."invoices-2.0.4"
-          (sources."lightning-5.8.2" // {
-            dependencies = [
-              sources."asyncjs-util-1.2.8"
-              sources."tiny-secp256k1-2.2.1"
-            ];
-          })
           (sources."ln-service-53.10.0" // {
             dependencies = [
               sources."@grpc/grpc-js-1.6.1"
-              sources."@types/node-17.0.23"
-              sources."@types/ws-8.5.3"
               sources."asyncjs-util-1.2.8"
               sources."lightning-5.9.0"
-              sources."tiny-secp256k1-2.2.1"
-              sources."type-fest-2.12.2"
             ];
           })
           sources."on-finished-2.3.0"
-          (sources."p2tr-1.3.0" // {
-            dependencies = [
-              sources."tiny-secp256k1-2.2.1"
-            ];
-          })
+          sources."p2tr-1.3.0"
           sources."psbt-2.0.0"
           sources."qs-6.9.7"
           sources."raw-body-2.4.3"
           sources."statuses-1.5.0"
-          sources."tiny-secp256k1-2.2.0"
-          sources."type-fest-2.12.0"
-          sources."uint8array-tools-0.0.7"
+          sources."type-fest-2.12.2"
         ];
       })
       (sources."ln-service-53.11.0" // {
         dependencies = [
           sources."@grpc/grpc-js-1.6.2"
           sources."@types/node-17.0.23"
-          sources."bolt09-0.2.3"
-          sources."lightning-5.10.1"
+          sources."@types/ws-8.5.3"
+          sources."bolt09-0.2.2"
+          sources."invoices-2.0.5"
+          (sources."lightning-5.10.1" // {
+            dependencies = [
+              sources."bolt09-0.2.3"
+            ];
+          })
+          sources."type-fest-2.12.2"
         ];
       })
       (sources."ln-sync-3.12.0" // {
         dependencies = [
-          (sources."invoices-2.0.4" // {
+          sources."@grpc/grpc-js-1.6.1"
+          sources."@types/node-17.0.23"
+          sources."@types/ws-8.5.3"
+          sources."body-parser-1.19.2"
+          sources."bolt09-0.2.2"
+          sources."depd-1.1.2"
+          sources."http-errors-1.8.1"
+          (sources."lightning-5.9.0" // {
             dependencies = [
+              sources."asyncjs-util-1.2.8"
               sources."bolt07-1.8.0"
-              sources."tiny-secp256k1-2.2.0"
+              sources."psbt-2.0.0"
             ];
           })
           (sources."ln-service-53.10.0" // {
@@ -81511,11 +81568,18 @@ in
               sources."bolt07-1.8.0"
             ];
           })
+          sources."on-finished-2.3.0"
+          sources."qs-6.9.7"
+          sources."raw-body-2.4.3"
+          sources."statuses-1.5.0"
+          sources."type-fest-2.12.2"
         ];
       })
       (sources."ln-telegram-3.21.1" // {
         dependencies = [
+          sources."@grpc/grpc-js-1.6.1"
           sources."@types/node-17.0.23"
+          sources."@types/ws-8.5.3"
           (sources."body-parser-1.19.2" // {
             dependencies = [
               sources."debug-2.6.9"
@@ -81526,21 +81590,20 @@ in
           sources."bolt09-0.2.2"
           sources."debug-4.3.4"
           sources."depd-1.1.2"
+          sources."goldengate-11.1.1"
           sources."grammy-1.7.1"
           sources."http-errors-1.8.1"
-          sources."invoices-2.0.4"
-          (sources."lightning-5.8.6" // {
+          (sources."lightning-5.9.0" // {
             dependencies = [
               sources."asyncjs-util-1.2.8"
-              sources."tiny-secp256k1-2.2.1"
             ];
           })
           sources."ln-service-53.10.0"
           (sources."ln-sync-3.11.1" // {
             dependencies = [
               sources."asyncjs-util-1.2.8"
+              sources."lightning-5.8.6"
               sources."ln-service-53.9.4"
-              sources."tiny-secp256k1-2.2.1"
             ];
           })
           sources."ms-2.1.2"
@@ -81549,8 +81612,7 @@ in
           sources."qs-6.9.7"
           sources."raw-body-2.4.3"
           sources."statuses-1.5.0"
-          sources."tiny-secp256k1-2.2.0"
-          sources."uint8array-tools-0.0.7"
+          sources."type-fest-2.12.2"
         ];
       })
       sources."lodash-4.17.21"
@@ -81643,9 +81705,9 @@ in
       (sources."paid-services-3.14.5" // {
         dependencies = [
           sources."@alexbosworth/fiat-1.0.1"
-          sources."@grpc/grpc-js-1.5.7"
+          sources."@grpc/grpc-js-1.6.1"
           sources."@types/node-17.0.23"
-          sources."@types/ws-8.5.2"
+          sources."@types/ws-8.5.3"
           sources."asyncjs-util-1.2.8"
           sources."body-parser-1.19.2"
           sources."bolt01-1.2.3"
@@ -81653,18 +81715,16 @@ in
           sources."bolt09-0.2.2"
           sources."depd-1.1.2"
           sources."http-errors-1.8.1"
-          (sources."invoices-2.0.4" // {
-            dependencies = [
-              sources."tiny-secp256k1-2.2.0"
-            ];
-          })
           sources."lightning-5.8.6"
           sources."ln-service-53.9.4"
           (sources."ln-sync-3.11.0" // {
             dependencies = [
+              sources."@grpc/grpc-js-1.5.7"
               sources."@types/node-17.0.21"
+              sources."@types/ws-8.5.2"
               sources."lightning-5.8.2"
               sources."ln-service-53.9.3"
+              sources."type-fest-2.12.0"
             ];
           })
           sources."on-finished-2.3.0"
@@ -81672,7 +81732,7 @@ in
           sources."qs-6.9.7"
           sources."raw-body-2.4.3"
           sources."statuses-1.5.0"
-          sources."type-fest-2.12.0"
+          sources."type-fest-2.12.2"
         ];
       })
       sources."parseurl-1.3.3"
@@ -81773,11 +81833,7 @@ in
       sources."text-hex-1.0.0"
       sources."through-2.3.8"
       sources."tiny-emitter-2.1.0"
-      (sources."tiny-secp256k1-2.2.1" // {
-        dependencies = [
-          sources."uint8array-tools-0.0.7"
-        ];
-      })
+      sources."tiny-secp256k1-2.2.1"
       sources."tmp-0.0.29"
       sources."to-readable-stream-1.0.0"
       sources."toidentifier-1.0.1"
@@ -81787,12 +81843,12 @@ in
       sources."tslib-2.3.1"
       sources."tweetnacl-1.0.3"
       sources."tweetnacl-util-0.15.1"
-      sources."type-fest-2.12.2"
+      sources."type-fest-0.21.3"
       sources."type-is-1.6.18"
       sources."typedarray-0.0.6"
       sources."typedarray-to-buffer-3.1.5"
       sources."typeforce-1.18.0"
-      sources."uint8array-tools-0.0.6"
+      sources."uint8array-tools-0.0.7"
       sources."unique-string-2.0.0"
       sources."unpipe-1.0.0"
       (sources."update-notifier-5.1.0" // {
@@ -84311,7 +84367,7 @@ in
       sources."colors-1.4.0"
       sources."commonmark-0.30.0"
       sources."constructs-3.3.268"
-      sources."date-format-4.0.6"
+      sources."date-format-4.0.7"
       sources."debug-4.3.4"
       sources."decamelize-5.0.1"
       sources."deep-equal-2.0.5"
@@ -84410,7 +84466,7 @@ in
       sources."jsonfile-6.1.0"
       sources."jsonschema-1.4.0"
       sources."locate-path-5.0.0"
-      sources."log4js-6.4.4"
+      sources."log4js-6.4.5"
       sources."lower-case-2.0.2"
       sources."lru-cache-6.0.0"
       sources."mdurl-1.0.1"
@@ -84451,7 +84507,7 @@ in
       sources."sort-json-2.0.1"
       sources."spdx-license-list-6.5.0"
       sources."sscaff-1.2.258"
-      (sources."streamroller-3.0.6" // {
+      (sources."streamroller-3.0.7" // {
         dependencies = [
           sources."fs-extra-10.0.1"
         ];
@@ -84562,7 +84618,7 @@ in
       sources."commonmark-0.30.0"
       sources."concat-map-0.0.1"
       sources."constructs-10.0.115"
-      sources."date-format-4.0.6"
+      sources."date-format-4.0.7"
       sources."debug-4.3.4"
       sources."decamelize-1.2.0"
       sources."deep-equal-2.0.5"
@@ -84718,7 +84774,7 @@ in
       sources."jsonschema-1.4.0"
       sources."locate-path-5.0.0"
       sources."lodash.isequal-4.5.0"
-      sources."log4js-6.4.4"
+      sources."log4js-6.4.5"
       sources."lru-cache-6.0.0"
       sources."mdurl-1.0.1"
       sources."merge2-1.4.1"
@@ -84770,7 +84826,7 @@ in
       sources."sort-json-2.0.1"
       sources."source-map-0.5.7"
       sources."spdx-license-list-6.5.0"
-      (sources."streamroller-3.0.6" // {
+      (sources."streamroller-3.0.7" // {
         dependencies = [
           sources."fs-extra-10.0.1"
           sources."jsonfile-6.1.0"
@@ -85250,6 +85306,23 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  coc-flutter = nodeEnv.buildNodePackage {
+    name = "coc-flutter";
+    packageName = "coc-flutter";
+    version = "1.9.7";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/coc-flutter/-/coc-flutter-1.9.7.tgz";
+      sha512 = "12tXdF76vIOKhswubUNsd69jva2QxVStJuKSL8Ul7qH664MH3Pk1H6h26V+xu+vAeJKLZYp27MFZQmlpnd82IQ==";
+    };
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "flutter support for (Neo)vim";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   coc-git = nodeEnv.buildNodePackage {
     name = "coc-git";
     packageName = "coc-git";
@@ -85474,7 +85547,7 @@ in
           sources."which-1.3.1"
         ];
       })
-      sources."date-format-4.0.6"
+      sources."date-format-4.0.7"
       sources."debounce-1.2.1"
       sources."debug-4.3.4"
       sources."deep-extend-0.6.0"
@@ -85544,7 +85617,7 @@ in
         ];
       })
       sources."lodash-4.17.21"
-      sources."log4js-6.4.4"
+      sources."log4js-6.4.5"
       sources."lru-cache-6.0.0"
       sources."metals-languageclient-0.4.2"
       sources."minimatch-3.1.2"
@@ -85594,7 +85667,7 @@ in
       sources."shell-quote-1.7.3"
       sources."side-channel-1.0.4"
       sources."signal-exit-3.0.7"
-      sources."streamroller-3.0.6"
+      sources."streamroller-3.0.7"
       sources."string.prototype.trimend-1.0.4"
       sources."string.prototype.trimstart-1.0.4"
       (sources."string_decoder-1.1.1" // {
@@ -85934,7 +86007,7 @@ in
       sources."domelementtype-1.3.1"
       sources."domhandler-2.4.2"
       sources."domutils-1.7.0"
-      sources."electron-to-chromium-1.4.109"
+      sources."electron-to-chromium-1.4.110"
       sources."emoji-regex-8.0.0"
       sources."entities-1.1.2"
       sources."error-ex-1.3.2"
@@ -89175,7 +89248,7 @@ in
       sources."@babel/template-7.16.7"
       sources."@babel/traverse-7.17.9"
       sources."@babel/types-7.17.0"
-      sources."@blueprintjs/colors-4.0.5"
+      sources."@blueprintjs/colors-4.1.0"
       sources."@blueprintjs/core-3.54.0"
       sources."@blueprintjs/icons-3.33.0"
       sources."@deltachat/message_parser_wasm-0.3.0"
@@ -89331,7 +89404,7 @@ in
       sources."duplexer3-0.1.4"
       sources."earcut-2.2.3"
       sources."electron-14.2.9"
-      sources."electron-to-chromium-1.4.109"
+      sources."electron-to-chromium-1.4.110"
       sources."emoji-js-clean-4.0.0"
       sources."emoji-mart-3.0.1"
       sources."emoji-regex-9.2.2"
@@ -90759,7 +90832,7 @@ in
         ];
       })
       sources."dot-prop-5.3.0"
-      sources."electron-to-chromium-1.4.109"
+      sources."electron-to-chromium-1.4.110"
       sources."emoji-regex-8.0.0"
       sources."emojilib-2.4.0"
       sources."end-of-stream-1.4.4"
@@ -92681,7 +92754,7 @@ in
         ];
       })
       sources."@types/webpack-dev-server-3.11.6"
-      sources."@types/webpack-env-1.16.3"
+      sources."@types/webpack-env-1.16.4"
       (sources."@types/webpack-sources-3.2.0" // {
         dependencies = [
           sources."source-map-0.7.3"
@@ -93215,7 +93288,7 @@ in
       sources."ecc-jsbn-0.1.2"
       sources."ee-first-1.1.1"
       sources."ejs-2.7.4"
-      sources."electron-to-chromium-1.4.109"
+      sources."electron-to-chromium-1.4.110"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -95420,7 +95493,7 @@ in
       sources."duplexer3-0.1.4"
       sources."duplexify-3.7.1"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.109"
+      sources."electron-to-chromium-1.4.110"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -97062,7 +97135,7 @@ in
       })
       sources."delay-5.0.0"
       sources."devtools-protocol-0.0.969999"
-      sources."electron-to-chromium-1.4.109"
+      sources."electron-to-chromium-1.4.110"
       sources."emoji-regex-8.0.0"
       sources."end-of-stream-1.4.4"
       sources."error-ex-1.3.2"
@@ -99694,7 +99767,7 @@ in
       sources."domutils-2.8.0"
       sources."dot-prop-5.3.0"
       sources."duplexer3-0.1.4"
-      sources."electron-to-chromium-1.4.109"
+      sources."electron-to-chromium-1.4.110"
       sources."emoji-regex-8.0.0"
       sources."end-of-stream-1.4.4"
       sources."entities-2.2.0"
@@ -101186,9 +101259,9 @@ in
           sources."tslib-2.1.0"
         ];
       })
-      (sources."@graphql-tools/import-6.6.11" // {
+      (sources."@graphql-tools/import-6.6.12" // {
         dependencies = [
-          sources."@graphql-tools/utils-8.6.7"
+          sources."@graphql-tools/utils-8.6.8"
           sources."tslib-2.3.1"
         ];
       })
@@ -101213,10 +101286,10 @@ in
           sources."tslib-2.3.1"
         ];
       })
-      (sources."@graphql-tools/schema-8.3.8" // {
+      (sources."@graphql-tools/schema-8.3.9" // {
         dependencies = [
-          sources."@graphql-tools/merge-8.2.8"
-          sources."@graphql-tools/utils-8.6.7"
+          sources."@graphql-tools/merge-8.2.9"
+          sources."@graphql-tools/utils-8.6.8"
           sources."tslib-2.3.1"
         ];
       })
@@ -101739,26 +101812,30 @@ in
       })
       sources."@cronvel/get-pixels-3.4.0"
       sources."@endemolshinegroup/cosmiconfig-typescript-loader-3.0.2"
-      sources."@graphql-tools/batch-execute-8.4.4"
-      sources."@graphql-tools/delegate-8.7.4"
-      sources."@graphql-tools/graphql-file-loader-7.3.9"
-      sources."@graphql-tools/import-6.6.11"
-      sources."@graphql-tools/json-file-loader-7.3.9"
-      sources."@graphql-tools/load-7.5.8"
-      sources."@graphql-tools/merge-8.2.8"
-      sources."@graphql-tools/schema-8.3.8"
-      (sources."@graphql-tools/url-loader-7.9.11" // {
-        dependencies = [
-          (sources."subscriptions-transport-ws-0.11.0" // {
-            dependencies = [
-              sources."ws-7.5.7"
-            ];
-          })
+      sources."@envelop/core-2.3.1"
+      sources."@envelop/disable-introspection-3.3.1"
+      sources."@envelop/parser-cache-4.3.1"
+      sources."@envelop/types-2.2.0"
+      sources."@envelop/validation-cache-4.3.1"
+      sources."@graphql-tools/batch-execute-8.4.5"
+      sources."@graphql-tools/delegate-8.7.6"
+      sources."@graphql-tools/graphql-file-loader-7.3.10"
+      sources."@graphql-tools/import-6.6.12"
+      sources."@graphql-tools/json-file-loader-7.3.10"
+      sources."@graphql-tools/load-7.5.9"
+      sources."@graphql-tools/merge-8.2.9"
+      sources."@graphql-tools/schema-8.3.9"
+      (sources."@graphql-tools/url-loader-7.9.13" // {
+        dependencies = [
           sources."ws-8.5.0"
         ];
       })
-      sources."@graphql-tools/utils-8.6.7"
-      sources."@graphql-tools/wrap-8.4.13"
+      sources."@graphql-tools/utils-8.6.8"
+      sources."@graphql-tools/wrap-8.4.15"
+      sources."@graphql-typed-document-node/core-3.1.1"
+      sources."@graphql-yoga/common-2.3.0"
+      sources."@graphql-yoga/node-2.3.0"
+      sources."@graphql-yoga/subscription-2.0.0"
       sources."@iarna/toml-2.2.5"
       sources."@n1ru4l/graphql-live-query-0.9.0"
       sources."@nodelib/fs.scandir-2.1.5"
@@ -101793,10 +101870,10 @@ in
         ];
       })
       sources."@oclif/screen-1.0.4"
+      sources."@repeaterjs/repeater-3.0.4"
       sources."@types/json-schema-7.0.9"
       sources."@types/node-17.0.24"
       sources."@types/parse-json-4.0.0"
-      sources."@types/websocket-1.0.5"
       sources."@types/ws-8.5.3"
       sources."abort-controller-3.0.0"
       sources."accepts-1.3.8"
@@ -101920,7 +101997,6 @@ in
       sources."graphql-language-service-parser-1.10.4"
       sources."graphql-language-service-types-1.8.7"
       sources."graphql-language-service-utils-2.5.1"
-      sources."graphql-sse-1.2.0"
       sources."graphql-ws-5.7.0"
       sources."has-flag-4.0.0"
       sources."http-errors-1.6.3"
@@ -102053,6 +102129,7 @@ in
       sources."symbol-observable-1.2.0"
       sources."sync-fetch-0.3.1"
       sources."terminal-kit-1.49.4"
+      sources."tiny-lru-7.0.6"
       sources."to-regex-range-5.0.1"
       sources."tr46-0.0.3"
       sources."tree-kit-0.7.4"
@@ -103585,7 +103662,7 @@ in
       sources."assert-plus-1.0.0"
       sources."async-2.6.4"
       sources."asynckit-0.4.0"
-      sources."aws-sdk-2.1115.0"
+      sources."aws-sdk-2.1116.0"
       sources."aws-sign2-0.7.0"
       sources."aws4-1.11.0"
       sources."base64-js-1.5.1"
@@ -105054,22 +105131,22 @@ in
       sources."@aws-sdk/abort-controller-3.55.0"
       sources."@aws-sdk/chunked-blob-reader-3.55.0"
       sources."@aws-sdk/chunked-blob-reader-native-3.58.0"
-      sources."@aws-sdk/client-s3-3.67.0"
-      sources."@aws-sdk/client-sso-3.67.0"
-      sources."@aws-sdk/client-sts-3.67.0"
+      sources."@aws-sdk/client-s3-3.72.0"
+      sources."@aws-sdk/client-sso-3.72.0"
+      sources."@aws-sdk/client-sts-3.72.0"
       sources."@aws-sdk/config-resolver-3.58.0"
       sources."@aws-sdk/credential-provider-env-3.55.0"
       sources."@aws-sdk/credential-provider-imds-3.58.0"
-      sources."@aws-sdk/credential-provider-ini-3.67.0"
-      sources."@aws-sdk/credential-provider-node-3.67.0"
+      sources."@aws-sdk/credential-provider-ini-3.72.0"
+      sources."@aws-sdk/credential-provider-node-3.72.0"
       sources."@aws-sdk/credential-provider-process-3.58.0"
-      sources."@aws-sdk/credential-provider-sso-3.67.0"
+      sources."@aws-sdk/credential-provider-sso-3.72.0"
       sources."@aws-sdk/credential-provider-web-identity-3.55.0"
       sources."@aws-sdk/eventstream-marshaller-3.58.0"
-      sources."@aws-sdk/eventstream-serde-browser-3.58.0"
+      sources."@aws-sdk/eventstream-serde-browser-3.72.0"
       sources."@aws-sdk/eventstream-serde-config-resolver-3.55.0"
-      sources."@aws-sdk/eventstream-serde-node-3.58.0"
-      sources."@aws-sdk/eventstream-serde-universal-3.58.0"
+      sources."@aws-sdk/eventstream-serde-node-3.72.0"
+      sources."@aws-sdk/eventstream-serde-universal-3.72.0"
       sources."@aws-sdk/fetch-http-handler-3.58.0"
       sources."@aws-sdk/hash-blob-browser-3.58.0"
       sources."@aws-sdk/hash-node-3.55.0"
@@ -105080,7 +105157,7 @@ in
       sources."@aws-sdk/middleware-bucket-endpoint-3.58.0"
       sources."@aws-sdk/middleware-content-length-3.58.0"
       sources."@aws-sdk/middleware-expect-continue-3.58.0"
-      sources."@aws-sdk/middleware-flexible-checksums-3.58.0"
+      sources."@aws-sdk/middleware-flexible-checksums-3.72.0"
       sources."@aws-sdk/middleware-header-default-3.58.0"
       sources."@aws-sdk/middleware-host-header-3.58.0"
       sources."@aws-sdk/middleware-location-constraint-3.55.0"
@@ -105103,12 +105180,12 @@ in
       sources."@aws-sdk/protocol-http-3.58.0"
       sources."@aws-sdk/querystring-builder-3.55.0"
       sources."@aws-sdk/querystring-parser-3.55.0"
-      sources."@aws-sdk/s3-request-presigner-3.67.0"
+      sources."@aws-sdk/s3-request-presigner-3.72.0"
       sources."@aws-sdk/service-error-classification-3.55.0"
       sources."@aws-sdk/shared-ini-file-loader-3.58.0"
       sources."@aws-sdk/signature-v4-3.58.0"
       sources."@aws-sdk/signature-v4-multi-region-3.66.0"
-      sources."@aws-sdk/smithy-client-3.55.0"
+      sources."@aws-sdk/smithy-client-3.72.0"
       sources."@aws-sdk/types-3.55.0"
       sources."@aws-sdk/url-parser-3.55.0"
       sources."@aws-sdk/util-arn-parser-3.55.0"
@@ -105118,9 +105195,9 @@ in
       sources."@aws-sdk/util-body-length-node-3.55.0"
       sources."@aws-sdk/util-buffer-from-3.55.0"
       sources."@aws-sdk/util-config-provider-3.55.0"
-      sources."@aws-sdk/util-create-request-3.58.0"
-      sources."@aws-sdk/util-defaults-mode-browser-3.55.0"
-      sources."@aws-sdk/util-defaults-mode-node-3.58.0"
+      sources."@aws-sdk/util-create-request-3.72.0"
+      sources."@aws-sdk/util-defaults-mode-browser-3.72.0"
+      sources."@aws-sdk/util-defaults-mode-node-3.72.0"
       sources."@aws-sdk/util-format-url-3.58.0"
       sources."@aws-sdk/util-hex-encoding-3.58.0"
       sources."@aws-sdk/util-locate-window-3.55.0"
@@ -105236,7 +105313,7 @@ in
       sources."async-mutex-0.1.4"
       sources."asynckit-0.4.0"
       sources."atob-2.1.2"
-      (sources."aws-sdk-2.1115.0" // {
+      (sources."aws-sdk-2.1116.0" // {
         dependencies = [
           sources."sax-1.2.1"
           sources."uuid-3.3.2"
@@ -107808,7 +107885,7 @@ in
       })
       sources."dotenv-8.6.0"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.109"
+      sources."electron-to-chromium-1.4.110"
       sources."emoji-regex-8.0.0"
       sources."encodeurl-1.0.2"
       sources."end-of-stream-1.4.4"
@@ -110923,7 +111000,7 @@ in
       sources."duplexer2-0.1.4"
       sources."duplexify-3.7.1"
       sources."ecc-jsbn-0.1.2"
-      sources."electron-to-chromium-1.4.109"
+      sources."electron-to-chromium-1.4.110"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -116217,7 +116294,7 @@ in
       sources."duplexer2-0.1.4"
       sources."ecc-jsbn-0.1.2"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.109"
+      sources."electron-to-chromium-1.4.110"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -116986,7 +117063,7 @@ in
       sources."domutils-2.8.0"
       sources."dotenv-7.0.0"
       sources."dotenv-expand-5.1.0"
-      sources."electron-to-chromium-1.4.109"
+      sources."electron-to-chromium-1.4.110"
       sources."entities-3.0.1"
       sources."error-ex-1.3.2"
       sources."escalade-3.1.1"
@@ -120353,7 +120430,7 @@ in
       sources."duplexify-3.7.1"
       sources."ee-first-1.1.1"
       sources."ejs-2.7.4"
-      sources."electron-to-chromium-1.4.109"
+      sources."electron-to-chromium-1.4.110"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -123299,7 +123376,7 @@ in
           sources."file-type-4.4.0"
         ];
       })
-      (sources."archiver-5.3.0" // {
+      (sources."archiver-5.3.1" // {
         dependencies = [
           sources."readable-stream-3.6.0"
         ];
@@ -123310,7 +123387,7 @@ in
       sources."async-3.2.3"
       sources."asynckit-0.4.0"
       sources."at-least-node-1.0.0"
-      (sources."aws-sdk-2.1115.0" // {
+      (sources."aws-sdk-2.1116.0" // {
         dependencies = [
           sources."buffer-4.9.2"
           sources."ieee754-1.1.13"
@@ -125640,7 +125717,7 @@ in
       sources."async-1.5.2"
       sources."async-limiter-1.0.1"
       sources."asynckit-0.4.0"
-      (sources."aws-sdk-2.1115.0" // {
+      (sources."aws-sdk-2.1116.0" // {
         dependencies = [
           sources."uuid-3.3.2"
         ];
@@ -126440,10 +126517,10 @@ in
   stylelint = nodeEnv.buildNodePackage {
     name = "stylelint";
     packageName = "stylelint";
-    version = "14.6.1";
+    version = "14.7.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/stylelint/-/stylelint-14.6.1.tgz";
-      sha512 = "FfNdvZUZdzh9KDQxDnO7Opp+prKh8OQVuSW8S13cBtxrooCbm6J6royhUeb++53WPMt04VB+ZbOz/QmzAijs6Q==";
+      url = "https://registry.npmjs.org/stylelint/-/stylelint-14.7.0.tgz";
+      sha512 = "vAVPAYaHhcexOiuvym0S64UWIIonMKgYz1Eh+SZgXKkKFLL+wwBzzWGH7Bdnk/HLyH3KlrX+tlisFdEG8ik+Lw==";
     };
     dependencies = [
       sources."@babel/code-frame-7.16.7"
@@ -132438,7 +132515,7 @@ in
       sources."depd-1.1.2"
       sources."destroy-1.0.4"
       sources."diff-5.0.0"
-      sources."diff2html-3.4.16"
+      sources."diff2html-3.4.17"
       sources."dnd-page-scroll-0.0.4"
       sources."ee-first-1.1.1"
       sources."emoji-regex-8.0.0"
@@ -132467,7 +132544,7 @@ in
           sources."depd-2.0.0"
         ];
       })
-      sources."fecha-4.2.2"
+      sources."fecha-4.2.3"
       sources."finalhandler-1.1.2"
       sources."fn.name-1.1.0"
       sources."forwarded-0.2.0"
@@ -137903,7 +137980,7 @@ in
       sources."universalify-2.0.0"
       sources."web-streams-polyfill-3.2.1"
       sources."which-2.0.2"
-      sources."yaml-2.0.0"
+      sources."yaml-2.0.1"
     ];
     buildInputs = globalBuildInputs;
     meta = {
