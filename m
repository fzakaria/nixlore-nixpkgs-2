From: "arj" <arj@thexyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add solidity-language-server
Date: Thu, 29 Sep 2022 08:25:24 +0000
Message-ID: <193479.patch.a4326af01b2e@nixpkgs.nixlore.dev>
In-Reply-To: <193479@nixpkgs.nixlore.dev>
References: <193479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193479/commits/a4326af01b2e5414758b29d2aec18665d9bf266d
X-GitHub-Login: arjinfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 2082 ++++++++++++-----
 2 files changed, 1510 insertions(+), 573 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 8ae9b1e05399..dc3de3bc180c 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -285,6 +285,7 @@
 , "smartdc"
 , "snyk"
 , "socket.io"
+, "solidity-language-server"
 , "speed-test"
 , "sql-formatter"
 , "ssb-server"
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index a4709f2a791d..99ca3c743be1 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -5161,13 +5161,13 @@ let
         sha512 = "A0NOZI+Glp3Xgcz6Na7i7o09+/+xm2m0UCU8gdtM2nIv6/cjLmhMZMqehSpTlgbx9omtLmV8LVqOskPEyWnmZQ==";
       };
     };
-    "@humanwhocodes/config-array-0.10.5" = {
+    "@humanwhocodes/config-array-0.10.6" = {
       name = "_at_humanwhocodes_slash_config-array";
       packageName = "@humanwhocodes/config-array";
-      version = "0.10.5";
+      version = "0.10.6";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@humanwhocodes/config-array/-/config-array-0.10.5.tgz";
-        sha512 = "XVVDtp+dVvRxMoxSiSfasYaG02VEe1qH5cKgMQJWhol6HwzbcqoCMJi8dAGoYAO57jhUyhI6cWuRiTcRaDaYug==";
+        url = "https://registry.npmjs.org/@humanwhocodes/config-array/-/config-array-0.10.6.tgz";
+        sha512 = "U/piU+VwXZsIgwnl+N+nRK12jCpHdc3s0UAc6zc1+HUgiESJxClpvYao/x9JwaN7onNeVb7kTlxlAvuEoaJ3ig==";
       };
     };
     "@humanwhocodes/config-array-0.5.0" = {
@@ -5728,13 +5728,13 @@ let
         sha512 = "4w+P0VkbjzEXC7kv8T1GJ/9AVaP9I6uasMZ/JcdwZBS3qwvKo5A5z9uGhP5c7TvItzcmPb44b5Mw2kT+WjUuAA==";
       };
     };
-    "@ledgerhq/devices-7.0.1" = {
+    "@ledgerhq/devices-7.0.2" = {
       name = "_at_ledgerhq_slash_devices";
       packageName = "@ledgerhq/devices";
-      version = "7.0.1";
+      version = "7.0.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ledgerhq/devices/-/devices-7.0.1.tgz";
-        sha512 = "LlAyDU5+GH0w+J1wscLU+Ga4z5a5ACKmMGQKILj5XscCtp63NjbtVdVt4oc/xrmoUdRqVehIw2Ui+e9nIF52yA==";
+        url = "https://registry.npmjs.org/@ledgerhq/devices/-/devices-7.0.2.tgz";
+        sha512 = "JfDAt0Ige21BoA4KE/vk2trB/8RtsdJTU1qGblCS09ludxPSUcZIN1XgWMr4LiNDpCOkOqriWE7DudSRxv5nXA==";
       };
     };
     "@ledgerhq/errors-5.50.0" = {
@@ -5746,13 +5746,13 @@ let
         sha512 = "gu6aJ/BHuRlpU7kgVpy2vcYk6atjB4iauP2ymF7Gk0ez0Y/6VSMVSJvubeEQN+IV60+OBK0JgeIZG7OiHaw8ow==";
       };
     };
-    "@ledgerhq/errors-6.10.2" = {
+    "@ledgerhq/errors-6.11.0" = {
       name = "_at_ledgerhq_slash_errors";
       packageName = "@ledgerhq/errors";
-      version = "6.10.2";
+      version = "6.11.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ledgerhq/errors/-/errors-6.10.2.tgz";
-        sha512 = "iMfEJPWaan8QaZw87WMUnFFRJqveE3FpU2ObTE0ydTJLPJNOUJjjurGBklqdWM/j5BIQvpi3byGKFChfNg8CaQ==";
+        url = "https://registry.npmjs.org/@ledgerhq/errors/-/errors-6.11.0.tgz";
+        sha512 = "z4Gb39Vt2bK77enmAI2kU25zIEPFaLfgkP53UizQfkj7mj72vieuR9Q2eAHLJsoiiITp/TJJdeWkc2PZyFw9ZQ==";
       };
     };
     "@ledgerhq/hw-transport-5.51.1" = {
@@ -5764,31 +5764,31 @@ let
         sha512 = "6wDYdbWrw9VwHIcoDnqWBaDFyviyjZWv6H9vz9Vyhe4Qd7TIFmbTl/eWs6hZvtZBza9K8y7zD8ChHwRI4s9tSw==";
       };
     };
-    "@ledgerhq/hw-transport-6.27.4" = {
+    "@ledgerhq/hw-transport-6.27.5" = {
       name = "_at_ledgerhq_slash_hw-transport";
       packageName = "@ledgerhq/hw-transport";
-      version = "6.27.4";
+      version = "6.27.5";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ledgerhq/hw-transport/-/hw-transport-6.27.4.tgz";
-        sha512 = "i3RYKfSIZ7PHM2sFljAU443qOYMTlghx8l5AZqsNKsXbawHkuOr7EtISW3zqbC0Wh3uws7u63qQ/50TLmylr7g==";
+        url = "https://registry.npmjs.org/@ledgerhq/hw-transport/-/hw-transport-6.27.5.tgz";
+        sha512 = "vHeOsWNEXGwQT7y1UQE3eULZQb2PzHdpuMjDDHpWYdNABckXOQDlyMThk9ZYzODhlIJIi3ASgpxLtbTFRhERjg==";
       };
     };
-    "@ledgerhq/hw-transport-node-hid-6.27.4" = {
+    "@ledgerhq/hw-transport-node-hid-6.27.5" = {
       name = "_at_ledgerhq_slash_hw-transport-node-hid";
       packageName = "@ledgerhq/hw-transport-node-hid";
-      version = "6.27.4";
+      version = "6.27.5";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ledgerhq/hw-transport-node-hid/-/hw-transport-node-hid-6.27.4.tgz";
-        sha512 = "7dnQMUXKPcnlHaJsPT3Oo5WXYfeIqqA6u0mo/rbvFdz3/KsJtDaBF2E3RtBXFHrDmXjBA0leqXFeWXdHDFdF3A==";
+        url = "https://registry.npmjs.org/@ledgerhq/hw-transport-node-hid/-/hw-transport-node-hid-6.27.5.tgz";
+        sha512 = "azE0klZLBc6VOEcUjVgWPz2XtcubEevQyGwNSCWxrUTedRjoyRbLZ8HbLYNKy/kZQOQr+YNeB9Oa8CItuA+Jzw==";
       };
     };
-    "@ledgerhq/hw-transport-node-hid-noevents-6.27.4" = {
+    "@ledgerhq/hw-transport-node-hid-noevents-6.27.5" = {
       name = "_at_ledgerhq_slash_hw-transport-node-hid-noevents";
       packageName = "@ledgerhq/hw-transport-node-hid-noevents";
-      version = "6.27.4";
+      version = "6.27.5";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@ledgerhq/hw-transport-node-hid-noevents/-/hw-transport-node-hid-noevents-6.27.4.tgz";
-        sha512 = "PlHtw9x7h40voLUvBAfcr1Phjo8rrRESEDsU0OY6doFoSHpjRFaNtQR1/okQ/A7hx19uXfqXOhbmrrBLNWrqsg==";
+        url = "https://registry.npmjs.org/@ledgerhq/hw-transport-node-hid-noevents/-/hw-transport-node-hid-noevents-6.27.5.tgz";
+        sha512 = "4CYA/SKOmjtGziRVoLyeEchgDr9LMa7+VOSWqEZwH1D3j8D0Vi6RYWKZsXpjyrVo3Os+cibAO5diAhJt8TsUdQ==";
       };
     };
     "@ledgerhq/hw-transport-u2f-5.36.0-deprecated" = {
@@ -5845,544 +5845,544 @@ let
         sha512 = "Hcv+nVC0kZnQ3tD9GVu5xSMR4VVYOteQIr/hwFPVEvPdlXqgGEuRjiheChHgdM+JyqdgNcmzZOX/tnl0JOiI7A==";
       };
     };
-    "@lerna/add-5.5.2" = {
+    "@lerna/add-5.5.4" = {
       name = "_at_lerna_slash_add";
       packageName = "@lerna/add";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/add/-/add-5.5.2.tgz";
-        sha512 = "YCBpwDtNICvjTEG7klXITXFC8pZd8NrmkC8yseaTGm51VPNneZVPJZHWhOlWM4spn50ELVP1p2nnSl6COt50aw==";
+        url = "https://registry.npmjs.org/@lerna/add/-/add-5.5.4.tgz";
+        sha512 = "eMEWdyH2ijjDuOCZ5qI7nZlWtVmOx/aABGyNmNEG1ChNDQSmxgEmmqxagQCtW7+T63e9AaHsjrxYahBWYBnuhw==";
       };
     };
-    "@lerna/bootstrap-5.5.2" = {
+    "@lerna/bootstrap-5.5.4" = {
       name = "_at_lerna_slash_bootstrap";
       packageName = "@lerna/bootstrap";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/bootstrap/-/bootstrap-5.5.2.tgz";
-        sha512 = "oJ9G1MC/TMukJAZAf+bPJ2veAiiUj6/BGe99nagQh7uiXhH1N0uItd/aMC6xBHggu0ZVOQEY7mvL0/z1lGsM4w==";
+        url = "https://registry.npmjs.org/@lerna/bootstrap/-/bootstrap-5.5.4.tgz";
+        sha512 = "MGC6naM0DrFNYTZPEW477uqWCqXmI4MRBKjtGNMiJhczYcFdD6x30u688zoAuO5HUoyqL6Uw7Ea28GVEyDm93Q==";
       };
     };
-    "@lerna/changed-5.5.2" = {
+    "@lerna/changed-5.5.4" = {
       name = "_at_lerna_slash_changed";
       packageName = "@lerna/changed";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/changed/-/changed-5.5.2.tgz";
-        sha512 = "/kF5TKkiXb0921aorZAMsNFAtcaVcDAvO7GndvcZZiDssc4K7weXhR+wsHi9e4dCJ2nVakhVJw0PqRNknd7x/A==";
+        url = "https://registry.npmjs.org/@lerna/changed/-/changed-5.5.4.tgz";
+        sha512 = "/tns9PA5m9XCKJk13RRJotCOFR/bZ+7zfxz20zpIELT9GehZLTaEPsItxVnlqQ4dMHMe0fl6XG6dFqeBqLOW4g==";
       };
     };
-    "@lerna/check-working-tree-5.5.2" = {
+    "@lerna/check-working-tree-5.5.4" = {
       name = "_at_lerna_slash_check-working-tree";
       packageName = "@lerna/check-working-tree";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/check-working-tree/-/check-working-tree-5.5.2.tgz";
-        sha512 = "FRkEe9Wcr8Lw3dR0AIOrWfODfEAcDKBF5Ol7bIA5wkPLMJbuPBgx4T1rABdRp94SVOnqkRwT9rrsFOESLcQJzQ==";
+        url = "https://registry.npmjs.org/@lerna/check-working-tree/-/check-working-tree-5.5.4.tgz";
+        sha512 = "uIHlEb/JSX9P230UNH69W21fWM4oKu8ulRdXuYCBckpbJkDz9nT1yS2y4wUHx+3GfXWqGKygTh8Z06vSdYg+2A==";
       };
     };
-    "@lerna/child-process-5.5.2" = {
+    "@lerna/child-process-5.5.4" = {
       name = "_at_lerna_slash_child-process";
       packageName = "@lerna/child-process";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/child-process/-/child-process-5.5.2.tgz";
-        sha512 = "JvTrIEDwq7bd0Nw/4TGAFa4miP8UKARfxhYwHkqX5vM+slNx3BiImkyDhG46C3zR2k/OrOK02CYbBUi6eI2OAw==";
+        url = "https://registry.npmjs.org/@lerna/child-process/-/child-process-5.5.4.tgz";
+        sha512 = "1QlxFASrKlV3cG7XPFolOdrS4W784zv4DgipmTxaP++VlVAwbrHhqUdIEytDV6d0rlRksf6LPYzJhXdwlBkCEQ==";
       };
     };
-    "@lerna/clean-5.5.2" = {
+    "@lerna/clean-5.5.4" = {
       name = "_at_lerna_slash_clean";
       packageName = "@lerna/clean";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/clean/-/clean-5.5.2.tgz";
-        sha512 = "C38x2B+yTg2zFWSV6/K6grX+7Dzgyw7YpRfhFr1Mat77mhku60lE3mqwU2qCLHlmKBmHV2rB85gYI8yysJ2rIg==";
+        url = "https://registry.npmjs.org/@lerna/clean/-/clean-5.5.4.tgz";
+        sha512 = "q1fXRm6ZXo3HrFfsgyY9C83haotPT/Xa5K8fQX6GADuNLk0Xo3+ycouHeidblRLmQtCa3WNPEmCthTuaWrSUoQ==";
       };
     };
-    "@lerna/cli-5.5.2" = {
+    "@lerna/cli-5.5.4" = {
       name = "_at_lerna_slash_cli";
       packageName = "@lerna/cli";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/cli/-/cli-5.5.2.tgz";
-        sha512 = "u32ulEL5CBNYZOTG5dRrVJUT8DovDzjrLj/y/MKXpuD127PwWDe0TE//1NP8qagTLBtn5EiKqiuZlosAYTpiBA==";
+        url = "https://registry.npmjs.org/@lerna/cli/-/cli-5.5.4.tgz";
+        sha512 = "4uJEFEN0QNnQgghbpdY5wLmBPOeUeBeCKGh9s2pc1fkn0I1wKDhG0QByOfcf+jGuid2bA7DXzvJRXRgq0fWw0A==";
       };
     };
-    "@lerna/collect-uncommitted-5.5.2" = {
+    "@lerna/collect-uncommitted-5.5.4" = {
       name = "_at_lerna_slash_collect-uncommitted";
       packageName = "@lerna/collect-uncommitted";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/collect-uncommitted/-/collect-uncommitted-5.5.2.tgz";
-        sha512 = "2SzH21lDz016Dhu3MjmID9iCMTHYiZ/iu0UKT4I6glmDa44kre18Bp8ihyNzBXNWryj6KjB/0wxgb6dOtccw9A==";
+        url = "https://registry.npmjs.org/@lerna/collect-uncommitted/-/collect-uncommitted-5.5.4.tgz";
+        sha512 = "xLCsp8Qx5z/BWCxqUt8W8Se2XJcCQE6YUAti9TSWD5Ar+M5Etkgz2YJiUjZfZrsWZPBCqNfGfxx9Sjs7a/r+8A==";
       };
     };
-    "@lerna/collect-updates-5.5.2" = {
+    "@lerna/collect-updates-5.5.4" = {
       name = "_at_lerna_slash_collect-updates";
       packageName = "@lerna/collect-updates";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/collect-updates/-/collect-updates-5.5.2.tgz";
-        sha512 = "EeAazUjRenojQujM8W2zAxbw8/qEf5qd0pQYFKLCKkT8f332hoYzH8aJqnpAVY5vjFxxxxpjFjExfvMKqkwWVQ==";
+        url = "https://registry.npmjs.org/@lerna/collect-updates/-/collect-updates-5.5.4.tgz";
+        sha512 = "m34bVoMO5QOd5K5uyAtQtkTiXBIEJHydXMwNXs+YTIAgy82JXNHfZE9vV63Fd5ZWOGY6ORthuXuC2Jn0Vx9tQA==";
       };
     };
-    "@lerna/command-5.5.2" = {
+    "@lerna/command-5.5.4" = {
       name = "_at_lerna_slash_command";
       packageName = "@lerna/command";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/command/-/command-5.5.2.tgz";
-        sha512 = "hcqKcngUCX6p9i2ipyzFVnTDZILAoxS0xn5YtLXLU2F16o/RIeEuhBrWeExhRXGBo1Rt3goxyq6/bKKaPU5i2Q==";
+        url = "https://registry.npmjs.org/@lerna/command/-/command-5.5.4.tgz";
+        sha512 = "/7drNy2DjVjDjm2knsDfEQIFEdRgPE2/lQ3yfEjVbXqs319o6KWbQVeoNy5GjGnLvc3v3eObA0cSJXHzEV11Bg==";
       };
     };
-    "@lerna/conventional-commits-5.5.2" = {
+    "@lerna/conventional-commits-5.5.4" = {
       name = "_at_lerna_slash_conventional-commits";
       packageName = "@lerna/conventional-commits";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/conventional-commits/-/conventional-commits-5.5.2.tgz";
-        sha512 = "lFq1RTx41QEPU7N1yyqQRhVH1zPpRqWbdSpepBnSgeUKw/aE0pbkgNi+C6BKuSB/9OzY78j1OPbZSYrk4OWEBQ==";
+        url = "https://registry.npmjs.org/@lerna/conventional-commits/-/conventional-commits-5.5.4.tgz";
+        sha512 = "zLcaveLXnIDYo3e9ChKsHSxiG7vOJeKdcoC5Fj8WH4DjAq/aqy15TE5SJr6aO8hOU/ph0EonPwyQBf4X2Lg5fg==";
       };
     };
-    "@lerna/create-5.5.2" = {
+    "@lerna/create-5.5.4" = {
       name = "_at_lerna_slash_create";
       packageName = "@lerna/create";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/create/-/create-5.5.2.tgz";
-        sha512 = "NawigXIAwPJjwDKTKo4aqmos8GIAYK8AQumwy027X418GzXf504L1acRm3c+3LmL1IrZTStWkqSNs56GrKRY9A==";
+        url = "https://registry.npmjs.org/@lerna/create/-/create-5.5.4.tgz";
+        sha512 = "mmZKy5U4OKBr/r8Tm6C8gubYHubQaHdPJ+aYuA/l4uCfK0p/Jly84Fy7M3kclcqm8FKDPKDhlp0Y2jnc32jBbA==";
       };
     };
-    "@lerna/create-symlink-5.5.2" = {
+    "@lerna/create-symlink-5.5.4" = {
       name = "_at_lerna_slash_create-symlink";
       packageName = "@lerna/create-symlink";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/create-symlink/-/create-symlink-5.5.2.tgz";
-        sha512 = "/C0SP2C5+Lvol4Uul0/p0YJML/AOv1dO4y3NrRpYGnN750AuQMuhJQsBcHip80sFStKnNaUxXQb82itkL/mduw==";
+        url = "https://registry.npmjs.org/@lerna/create-symlink/-/create-symlink-5.5.4.tgz";
+        sha512 = "TOfkeEQGhE90mvtky0Vpfl+6hwBz0tSXV0+gjRBmla/sYU/9+QoSH36TauHrmu/O3C8/CWtoGruxiWq8jP6Gyw==";
       };
     };
-    "@lerna/describe-ref-5.5.2" = {
+    "@lerna/describe-ref-5.5.4" = {
       name = "_at_lerna_slash_describe-ref";
       packageName = "@lerna/describe-ref";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/describe-ref/-/describe-ref-5.5.2.tgz";
-        sha512 = "JY1Lk8sHX4mBk83t1wW8ak+QWzlExZluOMUixIWLhzHlOzRXnx/WJnvW3E2UgN/RFOBHsI8XA6RmzV/xd/D44Q==";
+        url = "https://registry.npmjs.org/@lerna/describe-ref/-/describe-ref-5.5.4.tgz";
+        sha512 = "2LDEsuSbZTta7SuwKVo9ofeKvxqy4YFNOjEt7+JceZIfh4si3MjIPBX7l8AsCaUmwJnpOEYba0aau72AUAOtoA==";
       };
     };
-    "@lerna/diff-5.5.2" = {
+    "@lerna/diff-5.5.4" = {
       name = "_at_lerna_slash_diff";
       packageName = "@lerna/diff";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/diff/-/diff-5.5.2.tgz";
-        sha512 = "cBXCF/WXh59j6ydTObUB5vhij1cO1kmEVaW4su8rMqLy0eyAmYAckwnL4WIu3NUDlIm7ykaDp+itdAXPeUdDmw==";
+        url = "https://registry.npmjs.org/@lerna/diff/-/diff-5.5.4.tgz";
+        sha512 = "OTieqJA4zKAV0KeG0nXwPnCkwg3LH+ucXlelnj1w+gaP2ndHbJVwgUWXGpqCHk8tn935KKOULhP7BGmAwvTYlQ==";
       };
     };
-    "@lerna/exec-5.5.2" = {
+    "@lerna/exec-5.5.4" = {
       name = "_at_lerna_slash_exec";
       packageName = "@lerna/exec";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/exec/-/exec-5.5.2.tgz";
-        sha512 = "hwEIxSp3Gor5pMZp7jMrQ7qcfzyJOI5Zegj9K72M5KKRYSXI1uFxexZzN2ZJCso/rHg9H4TCa9P2wjmoo8KPag==";
+        url = "https://registry.npmjs.org/@lerna/exec/-/exec-5.5.4.tgz";
+        sha512 = "o1SQ+6/U6L8hih6+wAgjyOhqo2CKzMcW6YWLs5erRY9E6VCEc2kX7SW3223ehsAhUIPfG7n+KYPmuZbWvTpbGQ==";
       };
     };
-    "@lerna/filter-options-5.5.2" = {
+    "@lerna/filter-options-5.5.4" = {
       name = "_at_lerna_slash_filter-options";
       packageName = "@lerna/filter-options";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/filter-options/-/filter-options-5.5.2.tgz";
-        sha512 = "h9KrfntDjR1PTC0Xeu07dYytSdZ4jcKz/ykaqhELgXVDbzOUY9RnQd32e4XJ8KRSERMe4VS7DxOnxV4LNI0xqA==";
+        url = "https://registry.npmjs.org/@lerna/filter-options/-/filter-options-5.5.4.tgz";
+        sha512 = "t1amUypgloaKN8d3VN7GiJQd4ommDplxSisAMS8hztb6ail3EbxasRQ03GXz4+6yQ98sam+D03soqSWAJcinrw==";
       };
     };
-    "@lerna/filter-packages-5.5.2" = {
+    "@lerna/filter-packages-5.5.4" = {
       name = "_at_lerna_slash_filter-packages";
       packageName = "@lerna/filter-packages";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/filter-packages/-/filter-packages-5.5.2.tgz";
-        sha512 = "EaZA0ibWKnpBePFt5gVbiTYgXwOs01naVPcPnBQt5EhHVN878rUoNXNnhT/X/KXFiiy6v3CW53sczlqTNoFuSg==";
+        url = "https://registry.npmjs.org/@lerna/filter-packages/-/filter-packages-5.5.4.tgz";
+        sha512 = "mwpiF+L0np003AUp3ntKEFkNOXWBONwm9q8rW9TOR8OeqMXbxYWGLg2IR+Wc8EClmen79tahn076nUD85OLqew==";
       };
     };
-    "@lerna/get-npm-exec-opts-5.5.2" = {
+    "@lerna/get-npm-exec-opts-5.5.4" = {
       name = "_at_lerna_slash_get-npm-exec-opts";
       packageName = "@lerna/get-npm-exec-opts";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/get-npm-exec-opts/-/get-npm-exec-opts-5.5.2.tgz";
-        sha512 = "CSwUpQrEYe20KEJnpdLxeLdYMaIElTQM9SiiFKUwnm/825TObkdDQ/fAG9Vk3fkHljPcu7SiV1A/g2XkbmpJUA==";
+        url = "https://registry.npmjs.org/@lerna/get-npm-exec-opts/-/get-npm-exec-opts-5.5.4.tgz";
+        sha512 = "PLvSdt0woeOz3TZDHRshYVR9TSOUNunxZ4mE8f0tg9FPQ5R1uuwd2BF4HmEL7AlWFtFS+sOwuL9bI1btV1ELew==";
       };
     };
-    "@lerna/get-packed-5.5.2" = {
+    "@lerna/get-packed-5.5.4" = {
       name = "_at_lerna_slash_get-packed";
       packageName = "@lerna/get-packed";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/get-packed/-/get-packed-5.5.2.tgz";
-        sha512 = "C+2/oKqTdgskuK3SpoxzxJSffwQGRU/W8BA5rC/HmRN2xom8xlgZjP0Pcsv7ucW1BjE367hh+4E/BRZXPxuvVQ==";
+        url = "https://registry.npmjs.org/@lerna/get-packed/-/get-packed-5.5.4.tgz";
+        sha512 = "BXQcQ5rfdIa8hkDd4UdETWs9mDiFvmBRpSNxpgaRiuL1w7AXEaMREQgKOFiv8fv/e+z/F0SXD048Fptj8d5pjA==";
       };
     };
-    "@lerna/github-client-5.5.2" = {
+    "@lerna/github-client-5.5.4" = {
       name = "_at_lerna_slash_github-client";
       packageName = "@lerna/github-client";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/github-client/-/github-client-5.5.2.tgz";
-        sha512 = "aIed5+l+QoiQmlCvcRoGgJ9z0Wo/7BZU0cbcds7OyhB6e723xtBTk3nXOASFI9TdcRcrnVpOFOISUKU+48d7Ig==";
+        url = "https://registry.npmjs.org/@lerna/github-client/-/github-client-5.5.4.tgz";
+        sha512 = "m5vTRsHyfzh16T3fX3ipdjZyQwl4Gnwav4RmEaVUFp2uMqsr0TrML7LJ/eqOqjGvj/+JWa52rIQsUCQe9BJYag==";
       };
     };
-    "@lerna/gitlab-client-5.5.2" = {
+    "@lerna/gitlab-client-5.5.4" = {
       name = "_at_lerna_slash_gitlab-client";
       packageName = "@lerna/gitlab-client";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/gitlab-client/-/gitlab-client-5.5.2.tgz";
-        sha512 = "iSNk8ktwRXL5JgTYvKdEQASHLgo8Vq4RLX1hOFhOMszxKeT2kjCXLqefto3TlJ5xOGQb/kaGBm++jp+uZxhdog==";
+        url = "https://registry.npmjs.org/@lerna/gitlab-client/-/gitlab-client-5.5.4.tgz";
+        sha512 = "vPSr6xFxtOigFY/fE8oYF+360WsV+g2ZkoJB34FA6UucjWBBPu2W13ydUYfqvJYODJYFzhTjB9b8zf0MJ0KMrQ==";
       };
     };
-    "@lerna/global-options-5.5.2" = {
+    "@lerna/global-options-5.5.4" = {
       name = "_at_lerna_slash_global-options";
       packageName = "@lerna/global-options";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/global-options/-/global-options-5.5.2.tgz";
-        sha512 = "YaFCLMm7oThPpmRvrDX/VuoihrWCqBVm3zG+c8OM7sjs1MXDKycbdhtjzIwysWocEpf0NjUtdQS7v6gUhfNiFQ==";
+        url = "https://registry.npmjs.org/@lerna/global-options/-/global-options-5.5.4.tgz";
+        sha512 = "J2K4CsnYuKrW7bDR2gRABUFFrLaJ5z4GaaDpaKtQi6sHFKcVBfYz0B51Fe3NGFOvrct4YS9N7SgKDxPd5Nznig==";
       };
     };
-    "@lerna/has-npm-version-5.5.2" = {
+    "@lerna/has-npm-version-5.5.4" = {
       name = "_at_lerna_slash_has-npm-version";
       packageName = "@lerna/has-npm-version";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/has-npm-version/-/has-npm-version-5.5.2.tgz";
-        sha512 = "8BHJCVPy5o0vERm0jjcwYSCNOK+EclbufR05kqorsYzCu0xWPOc3SDlo5mXuWsG61SlT3RdV9SJ3Rab15fOLAg==";
+        url = "https://registry.npmjs.org/@lerna/has-npm-version/-/has-npm-version-5.5.4.tgz";
+        sha512 = "l+nDc/QYvfA5f0tFxzd9mZ/SP0nfxbqpZ9csGyqU8NV/40fHRRouO+fcLtxjcG/mruMjiAB/P216BBbRmGb2VA==";
       };
     };
-    "@lerna/import-5.5.2" = {
+    "@lerna/import-5.5.4" = {
       name = "_at_lerna_slash_import";
       packageName = "@lerna/import";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/import/-/import-5.5.2.tgz";
-        sha512 = "QtHJEo/9RRO9oILzSK45k5apsAyUEgwpGj4Ys3gZ7rFuXQ4+xHi9R6YC0IjwyiSfoN/i3Qbsku+PByxhhzkxHQ==";
+        url = "https://registry.npmjs.org/@lerna/import/-/import-5.5.4.tgz";
+        sha512 = "1edy4e+0w4/awahc3uPvRQngIHbri5BGZZbjvsX8aKlPUd9pFg5U9/5w3lVE5jnZFRnqwhpJyyvJjL2M5F6IgQ==";
       };
     };
-    "@lerna/info-5.5.2" = {
+    "@lerna/info-5.5.4" = {
       name = "_at_lerna_slash_info";
       packageName = "@lerna/info";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/info/-/info-5.5.2.tgz";
-        sha512 = "Ek+bCooAfng+K4Fgy9i6jKBMpZZQ3lQpv6SWg8TbrwGR/el8FYBJod3+I5khJ2RJqHAmjLBz6wiSyVPMjwvptw==";
+        url = "https://registry.npmjs.org/@lerna/info/-/info-5.5.4.tgz";
+        sha512 = "JgYRP2WZUCuiYyf3CQjqEMGoqWpM7t/bammKW/sC3P0/xGSykh45vdRwVojcu4fGRZ/YS7sfFt28Dbw4QFp0iQ==";
       };
     };
-    "@lerna/init-5.5.2" = {
+    "@lerna/init-5.5.4" = {
       name = "_at_lerna_slash_init";
       packageName = "@lerna/init";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/init/-/init-5.5.2.tgz";
-        sha512 = "CKHrcOlm2XXXF384FeCKK+CjKBW22HkJ5CcLlU1gnTFD2QarrBwTOGjpRaREXP8T/k3q7h0W0FK8B77opqLwDg==";
+        url = "https://registry.npmjs.org/@lerna/init/-/init-5.5.4.tgz";
+        sha512 = "BteH3O8ywUN8eBhwzOey3gTXxxKRxGz1JJ6tP1mA0KZoJgiBsSFoZbx7SJeGrR8gY7kmEyvXTY1geaxmb7V+vQ==";
       };
     };
-    "@lerna/link-5.5.2" = {
+    "@lerna/link-5.5.4" = {
       name = "_at_lerna_slash_link";
       packageName = "@lerna/link";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/link/-/link-5.5.2.tgz";
-        sha512 = "B/0a+biXO2uMSbNw1Vv9YMrfse0i8HU9mrrWQbXIHws3j0i5Wxuxvd7B/r0xzYN5LF5AFDxrPjPNTgC49U/58Q==";
+        url = "https://registry.npmjs.org/@lerna/link/-/link-5.5.4.tgz";
+        sha512 = "/kFST918MLhvWbs3szbUw3/6pPa0/vS77WnHk8n3S3v/PuzUEjm9CncYrZ0xB1ZiGk6oa4YTPWMlqyYMY1k0hQ==";
       };
     };
-    "@lerna/list-5.5.2" = {
+    "@lerna/list-5.5.4" = {
       name = "_at_lerna_slash_list";
       packageName = "@lerna/list";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/list/-/list-5.5.2.tgz";
-        sha512 = "uC/LRq9zcOM33vV6l4Nmx18vXNNIcaxFHVCBOC3IxZJb0MTPzKFqlu/YIVQaJMWeHpiIo6OfbK4mbH1h8yXmHw==";
+        url = "https://registry.npmjs.org/@lerna/list/-/list-5.5.4.tgz";
+        sha512 = "ppLy99mQYoDkO+SxqnknPYqOnO+iJskb0G2h2fLF4ZK98oy2duJWkkehagwCVtmPax/DqWDDc/IAj+KWpcC0bQ==";
       };
     };
-    "@lerna/listable-5.5.2" = {
+    "@lerna/listable-5.5.4" = {
       name = "_at_lerna_slash_listable";
       packageName = "@lerna/listable";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/listable/-/listable-5.5.2.tgz";
-        sha512 = "CEDTaLB8V7faSSTgB1II1USpda5PQWUkfsvDJekJ4yZ4dql3XnzqdVZ48zLqPArl/30e0g1gWGOBkdKqswY+Yg==";
+        url = "https://registry.npmjs.org/@lerna/listable/-/listable-5.5.4.tgz";
+        sha512 = "c6acWwSDQE5zeBcnH3m+mwfDr3zr515LsC30tXRenkqp4lbXeyrUPw0Mckw1ksw2nyb5LZl8gQnrFbAKC8gBSA==";
       };
     };
-    "@lerna/log-packed-5.5.2" = {
+    "@lerna/log-packed-5.5.4" = {
       name = "_at_lerna_slash_log-packed";
       packageName = "@lerna/log-packed";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/log-packed/-/log-packed-5.5.2.tgz";
-        sha512 = "k1tKZdNuAIj9t7ZJBSzua5zEnPoweKLpuXYzuiBE8CALBfl2Zf9szsbDQDsERDOxQ365+FEgK+GfkmvxtYx4tw==";
+        url = "https://registry.npmjs.org/@lerna/log-packed/-/log-packed-5.5.4.tgz";
+        sha512 = "g3lW5yIIe66aVTOYn78+h21GR9gr/WdU3/z8jm0VzGC+VR7KqCKU+49JOCOh7LlNf7sY4ZE6ZbaZptp5wUjrgQ==";
       };
     };
-    "@lerna/npm-conf-5.5.2" = {
+    "@lerna/npm-conf-5.5.4" = {
       name = "_at_lerna_slash_npm-conf";
       packageName = "@lerna/npm-conf";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/npm-conf/-/npm-conf-5.5.2.tgz";
-        sha512 = "X2EE1TCSfsYy2XTUUN0+QXXEPvecuGk3mpTXR5KP+ScAs0WmTisRLyJ9lofh/9e0SIIGdVYmh2PykhgduyOKsg==";
+        url = "https://registry.npmjs.org/@lerna/npm-conf/-/npm-conf-5.5.4.tgz";
+        sha512 = "BwnP0ezR84nQ5Sh0CdH77Q8evDcqP9bFUdjX6eZT4Rxl0432ocB1YpweNnUDQO4Boxj/FiOu/OaE0Kej+I+5ew==";
       };
     };
-    "@lerna/npm-dist-tag-5.5.2" = {
+    "@lerna/npm-dist-tag-5.5.4" = {
       name = "_at_lerna_slash_npm-dist-tag";
       packageName = "@lerna/npm-dist-tag";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/npm-dist-tag/-/npm-dist-tag-5.5.2.tgz";
-        sha512 = "Od4liA0ISunwatHxArHdaxFc/m9dXMI0fAFqbScgeqVkY8OeoHEY/AlINjglYChtGcbKdHm1ml8qvlK9Tr2EXg==";
+        url = "https://registry.npmjs.org/@lerna/npm-dist-tag/-/npm-dist-tag-5.5.4.tgz";
+        sha512 = "aAisCh5b2+6cjLxZh03/MGGcBjL7KNBWi5qW6OCdQQpcxH5r0aUJ5F1rmXJE0qxgsLWaGRLzngWk+v6VJHqYJQ==";
       };
     };
-    "@lerna/npm-install-5.5.2" = {
+    "@lerna/npm-install-5.5.4" = {
       name = "_at_lerna_slash_npm-install";
       packageName = "@lerna/npm-install";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/npm-install/-/npm-install-5.5.2.tgz";
-        sha512 = "aDIDRS9C9uWheuc6JEntNqTcaTcSFyTx4FgUw5FDHrwsTZ9TiEAB9O+XyDKIlcGHlNviuQt270boUHjsvOoMcg==";
+        url = "https://registry.npmjs.org/@lerna/npm-install/-/npm-install-5.5.4.tgz";
+        sha512 = "lglf2KRxg30dCvNWwxQRJmCfXC51byNqYQt9/dFrnWcotHwpNRIFnVM3tWMdVxlwJMiozU/PjUFBateaxmukXw==";
       };
     };
-    "@lerna/npm-publish-5.5.2" = {
+    "@lerna/npm-publish-5.5.4" = {
       name = "_at_lerna_slash_npm-publish";
       packageName = "@lerna/npm-publish";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/npm-publish/-/npm-publish-5.5.2.tgz";
-        sha512 = "TRYkkocg/VFy9MwWtfIa2gNXFkMwkDfaS1exgJK4DKbjH3hiBo/cDG3Zx/jMBGvetv4CLsC2n+phRhozgCezTA==";
+        url = "https://registry.npmjs.org/@lerna/npm-publish/-/npm-publish-5.5.4.tgz";
+        sha512 = "Z3GQqby0FR7HW82/t7j7nOF9pfSwNVmgms0zTq7a8YaEe8uDlAxGMW4sVN8uT89mZfBfS6R1WMlBbC5Ea+jy/A==";
       };
     };
-    "@lerna/npm-run-script-5.5.2" = {
+    "@lerna/npm-run-script-5.5.4" = {
       name = "_at_lerna_slash_npm-run-script";
       packageName = "@lerna/npm-run-script";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/npm-run-script/-/npm-run-script-5.5.2.tgz";
-        sha512 = "lKn4ybw/97SMR/0j5UcJraL+gpfXv2HWKmlrG47JuAMJaEFkQQyCh4EdP3cGPCnSzrI5zXsil8SS/JelkhQpkg==";
+        url = "https://registry.npmjs.org/@lerna/npm-run-script/-/npm-run-script-5.5.4.tgz";
+        sha512 = "fwHZRTGUldN9D2Rugg0HdwE8A8OZ7CF7g63y7OjzIoxASqtZBDyHZgrVbY/xZcrhqCF0+VJ1vR0c/uFwtWFrtA==";
       };
     };
-    "@lerna/otplease-5.5.2" = {
+    "@lerna/otplease-5.5.4" = {
       name = "_at_lerna_slash_otplease";
       packageName = "@lerna/otplease";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/otplease/-/otplease-5.5.2.tgz";
-        sha512 = "kZwSWTLGFWLoFX0p6RJ8AARIo6P/wkIcUyAFrVU3YTesN7KqbujpzaVTf5bAWsDdeiRWizCGM1TVw2IDUtStQg==";
+        url = "https://registry.npmjs.org/@lerna/otplease/-/otplease-5.5.4.tgz";
+        sha512 = "c/tSjuMGw0esoxqtW0Qs2gCcvFDCrOlFnd4EgTJQKUSbNwVrabMkDJRMP0zu7UiSYJCCWKlBnjpBCiBXNG2H4A==";
       };
     };
-    "@lerna/output-5.5.2" = {
+    "@lerna/output-5.5.4" = {
       name = "_at_lerna_slash_output";
       packageName = "@lerna/output";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/output/-/output-5.5.2.tgz";
-        sha512 = "Sv5qMvwnY7RGUw3JHyNUHNlQ4f/167kK1tczCaHUXa1SmOq5adMBbiMNApa2y5s8B+v9OahkU2nnOOaIuVy0HQ==";
+        url = "https://registry.npmjs.org/@lerna/output/-/output-5.5.4.tgz";
+        sha512 = "qiYtDQ4k9sXzXRlbSuLUFDNLk42sJY3n7x7fWKt6v5I9s2uh5d3cBctBuvV8+YX82H1inQ9hpyFafzOBO8tbCA==";
       };
     };
-    "@lerna/pack-directory-5.5.2" = {
+    "@lerna/pack-directory-5.5.4" = {
       name = "_at_lerna_slash_pack-directory";
       packageName = "@lerna/pack-directory";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/pack-directory/-/pack-directory-5.5.2.tgz";
-        sha512 = "LvBbOeSwbpHPL7w9cI0Jtpa6r61N3KboD4nutNlWaT9LRv0dLlex2k10Pfc8u15agQ62leLhHa6UmjFt16msEA==";
+        url = "https://registry.npmjs.org/@lerna/pack-directory/-/pack-directory-5.5.4.tgz";
+        sha512 = "yUhu8ADzUZOZPfimMwlxxuxIweXitMKTVAmhz9eruiNHxsc0GpKb89yemep03iXqtrjC1Pt/QsS+dhJNNKdZ4A==";
       };
     };
-    "@lerna/package-5.5.2" = {
+    "@lerna/package-5.5.4" = {
       name = "_at_lerna_slash_package";
       packageName = "@lerna/package";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/package/-/package-5.5.2.tgz";
-        sha512 = "/36+oq5Q63EYSyjW5mHPR3aMrXDo6Wn8zKcl9Dfd4bn+w0AfK/EbId7iB/TrFaNdGtw8CrhK+e5CmgiMBeXMPw==";
+        url = "https://registry.npmjs.org/@lerna/package/-/package-5.5.4.tgz";
+        sha512 = "wpBcq4zVFVQOJI9QT0TJItRjl6jGSGFp93n4D8KHXXiyeKmN9CW4EnwFY9bnT3r5OteZN+eorD6r2TnRe8VPDg==";
       };
     };
-    "@lerna/package-graph-5.5.2" = {
+    "@lerna/package-graph-5.5.4" = {
       name = "_at_lerna_slash_package-graph";
       packageName = "@lerna/package-graph";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/package-graph/-/package-graph-5.5.2.tgz";
-        sha512 = "tyMokkrktvohhU3PE3nZLdjrmozcrV8ql37u0l/axHXrfNiV3RDn9ENVvYXnLnP2BCHV572RRpbI5kYto4wtRg==";
+        url = "https://registry.npmjs.org/@lerna/package-graph/-/package-graph-5.5.4.tgz";
+        sha512 = "1g0c08mooZBtrIG8gMOdpbZ3rn5VM+e47pLFAXZcfGUaNUfc0OM58Z50ONiJq23XlJmS4vQ2e4X3cs7Hc7+Dxw==";
       };
     };
-    "@lerna/prerelease-id-from-version-5.5.2" = {
+    "@lerna/prerelease-id-from-version-5.5.4" = {
       name = "_at_lerna_slash_prerelease-id-from-version";
       packageName = "@lerna/prerelease-id-from-version";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/prerelease-id-from-version/-/prerelease-id-from-version-5.5.2.tgz";
-        sha512 = "FokuA8PFH+YMlbVvPsrTWgfZzaeXDmSmXGKzF8yEM7008UOFx9a3ivDzPnRK7IDaO9nUmt++Snb3QLey1ldYlQ==";
+        url = "https://registry.npmjs.org/@lerna/prerelease-id-from-version/-/prerelease-id-from-version-5.5.4.tgz";
+        sha512 = "IHNQxbILrRGhw9CCdqy0ncSjDpNvdJCcaGFh3+TJRx6Bjhl5ifbUjI0gBUxd7i5Aict5dguWlhAWHQpef48AqA==";
       };
     };
-    "@lerna/profiler-5.5.2" = {
+    "@lerna/profiler-5.5.4" = {
       name = "_at_lerna_slash_profiler";
       packageName = "@lerna/profiler";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/profiler/-/profiler-5.5.2.tgz";
-        sha512 = "030TM1sG0h/vSJ+49e8K1HtVIt94i6lOIRILTF4zkx+O00Fcg91wBtdIduKhZZt1ziWRi1v2soijKR26IDC+Tg==";
+        url = "https://registry.npmjs.org/@lerna/profiler/-/profiler-5.5.4.tgz";
+        sha512 = "LPnO8mXhXSBT8PD5pEWkgd+2d8lJqQ0fnwcIPG0B8o6tnQrSc2gXLNxStYOFedzcZXRhAYiFVrf5VjOKHV6Ghw==";
       };
     };
-    "@lerna/project-5.5.2" = {
+    "@lerna/project-5.5.4" = {
       name = "_at_lerna_slash_project";
       packageName = "@lerna/project";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/project/-/project-5.5.2.tgz";
-        sha512 = "NtHov7CCM3DHbj6xaD9lTErOnEmz0s+piJP/nVw6aIvfkhvUl1fB6SnttM+0GHZrT6WSIXFWsb0pkRMTBn55Bw==";
+        url = "https://registry.npmjs.org/@lerna/project/-/project-5.5.4.tgz";
+        sha512 = "iLdyc+jPU0cR6BQO3V3Sf51WP3Oac+I/+518dIGdWS7ot9nEbjuZripHJjIkyZKSfnKPTEtz2aUta0ndoewwuQ==";
       };
     };
-    "@lerna/prompt-5.5.2" = {
+    "@lerna/prompt-5.5.4" = {
       name = "_at_lerna_slash_prompt";
       packageName = "@lerna/prompt";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/prompt/-/prompt-5.5.2.tgz";
-        sha512 = "flV5SOu9CZrTf2YxGgMPwiAsv2jkUzyIs3cTTdFhFtKoZV7YPVZkGyMhqhEMIuUCOeITFY+emar9iPS6d7U4Jg==";
+        url = "https://registry.npmjs.org/@lerna/prompt/-/prompt-5.5.4.tgz";
+        sha512 = "X8H2V4dDkFLYzZkMTillvuGAphU5fTDR66HgZlhgKtbJjm7OrjxhoRdk/YlMpI+HdYwXhdUzhEe9YJEhqhfe6w==";
       };
     };
-    "@lerna/publish-5.5.2" = {
+    "@lerna/publish-5.5.4" = {
       name = "_at_lerna_slash_publish";
       packageName = "@lerna/publish";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/publish/-/publish-5.5.2.tgz";
-        sha512 = "ZC8LP4I3nLcVIcyqiRAVvGRaCkHHBdYVcqtF7S9KA8w2VvuAeqHRFUTIhKBziVbYnwI2uzJXGIRWP50U+p/wAA==";
+        url = "https://registry.npmjs.org/@lerna/publish/-/publish-5.5.4.tgz";
+        sha512 = "zBlZsk+NBUfg4o7ycKH8/hc4NRJWd4RmxB6Kn7xo7MOJMW3x+K4aABcqY2GGxEMUxx3rBBVPIdziVWbyS7UIxA==";
       };
     };
-    "@lerna/pulse-till-done-5.5.2" = {
+    "@lerna/pulse-till-done-5.5.4" = {
       name = "_at_lerna_slash_pulse-till-done";
       packageName = "@lerna/pulse-till-done";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/pulse-till-done/-/pulse-till-done-5.5.2.tgz";
-        sha512 = "e8sRby4FxSU9QjdRYXvHQtb5GMVO5XDnSH83RWdSxAVFGVEVWKqI3qg3otGH1JlD/kOu195d+ZzndF9qqMvveQ==";
+        url = "https://registry.npmjs.org/@lerna/pulse-till-done/-/pulse-till-done-5.5.4.tgz";
+        sha512 = "xC4/QPnIQfrE1aA8W5w6AfaT0gTm8SeVmrsQzMMlUTJ2JAnflsHv1oG69M89xq2DrlXsEVaah56Xbjavy+woQg==";
       };
     };
-    "@lerna/query-graph-5.5.2" = {
+    "@lerna/query-graph-5.5.4" = {
       name = "_at_lerna_slash_query-graph";
       packageName = "@lerna/query-graph";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/query-graph/-/query-graph-5.5.2.tgz";
-        sha512 = "krKt+mvGm+9fp71ZGUO1MiUZsL+W6dAKx5kBPNWkrw5TFZCasZJHRSIqby9iXpjma+MYohjFjLVvg1PIYKt/kg==";
+        url = "https://registry.npmjs.org/@lerna/query-graph/-/query-graph-5.5.4.tgz";
+        sha512 = "TJsmJ++3NpEs+LxF0B02hAv2HigJ9ffa9e+paK27oE8sTiH3YataMHaNu5ZkeotJTw7u0IiRLm0zi4z4xoRlLg==";
       };
     };
-    "@lerna/resolve-symlink-5.5.2" = {
+    "@lerna/resolve-symlink-5.5.4" = {
       name = "_at_lerna_slash_resolve-symlink";
       packageName = "@lerna/resolve-symlink";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/resolve-symlink/-/resolve-symlink-5.5.2.tgz";
-        sha512 = "JLJg6/IFqpmGjFfKvj+lntcsGGWbIxF2uAcrVKldqwcPTmlMvolg51lL+wqII3s8N3gZIGdxhjXfhDdKuKtEzQ==";
+        url = "https://registry.npmjs.org/@lerna/resolve-symlink/-/resolve-symlink-5.5.4.tgz";
+        sha512 = "cAIXELf04dHx/XF/2njCM0bpiyup6Nedpmm1XNJzrJuWrGmwK2qW5F2wQ/RHXWXsLIe/BsOl/hfEONm7o7k8sA==";
       };
     };
-    "@lerna/rimraf-dir-5.5.2" = {
+    "@lerna/rimraf-dir-5.5.4" = {
       name = "_at_lerna_slash_rimraf-dir";
       packageName = "@lerna/rimraf-dir";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/rimraf-dir/-/rimraf-dir-5.5.2.tgz";
-        sha512 = "siE1RpEpSLFlnnbAJZz+CuBIcOqXrhR/SXVBnPDpIg4tGgHns+Q99m6K29ltuh+vZMBLMYnnyfPYitJFYTC3MQ==";
+        url = "https://registry.npmjs.org/@lerna/rimraf-dir/-/rimraf-dir-5.5.4.tgz";
+        sha512 = "++I7ToqICE4KSqi4T8enfcou8XPZV3gmrpARVD9VW4Tz3w8BP/JijB6AJwgZKojdqQenXU7u3lLTzfepKN1iOA==";
       };
     };
-    "@lerna/run-5.5.2" = {
+    "@lerna/run-5.5.4" = {
       name = "_at_lerna_slash_run";
       packageName = "@lerna/run";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/run/-/run-5.5.2.tgz";
-        sha512 = "KVMkjL2ehW+/6VAwTTLgq82Rgw4W6vOz1I9XwwO/bk9h7DoY1HlE8leaaYRNqT+Cv437A9AwggR+LswhoK3alA==";
+        url = "https://registry.npmjs.org/@lerna/run/-/run-5.5.4.tgz";
+        sha512 = "R9g+4nfIDgK+I4RleAJpXrStzLlUCEHR/rxH2t5LJ6DLaoKUG6oeRZsf2w/It/r2IMV1dq2xG6chs+H1o1J+Ow==";
       };
     };
-    "@lerna/run-lifecycle-5.5.2" = {
+    "@lerna/run-lifecycle-5.5.4" = {
       name = "_at_lerna_slash_run-lifecycle";
       packageName = "@lerna/run-lifecycle";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/run-lifecycle/-/run-lifecycle-5.5.2.tgz";
-        sha512 = "d5pF0abAv6MVNG3xhG1BakHZtr93vIn27aqgBvu9XK1CW6GdbpBpCv1kc8RjHyOpjjFDt4+uK2TG7s7T0oCZPw==";
+        url = "https://registry.npmjs.org/@lerna/run-lifecycle/-/run-lifecycle-5.5.4.tgz";
+        sha512 = "MIE8HJml8gWkH5jt/5omiPr69VUMUPwvhkf6Irpg5yxIE5K4oeViVZMay2v6cPA9jAeTDCshHb7gt2EPBSsYQA==";
       };
     };
-    "@lerna/run-topologically-5.5.2" = {
+    "@lerna/run-topologically-5.5.4" = {
       name = "_at_lerna_slash_run-topologically";
       packageName = "@lerna/run-topologically";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/run-topologically/-/run-topologically-5.5.2.tgz";
-        sha512 = "o3XYXk7hG8ijUjejgXoa7fuQvzEohMUm4AB5SPBbvq1BhoqIZfW50KlBNjud1zVD4OsA8jJOfjItcY9KfxowuA==";
+        url = "https://registry.npmjs.org/@lerna/run-topologically/-/run-topologically-5.5.4.tgz";
+        sha512 = "p1UNHgR8sOaS40nVD0HyqwmawDXBOikIibjbJLcY2QuvWwzAGKjfWm/sAXagYjgzaPYQAhaHyOxTdGe8T+a7uQ==";
       };
     };
-    "@lerna/symlink-binary-5.5.2" = {
+    "@lerna/symlink-binary-5.5.4" = {
       name = "_at_lerna_slash_symlink-binary";
       packageName = "@lerna/symlink-binary";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/symlink-binary/-/symlink-binary-5.5.2.tgz";
-        sha512 = "fQAN0ClwlVLThqm+m9d4lIfa2TuONocdNQocmou8UBDI/C/VVW6dvD+tSL3I4jYIYJWsXJe1hBBjil4ZYXpQrQ==";
+        url = "https://registry.npmjs.org/@lerna/symlink-binary/-/symlink-binary-5.5.4.tgz";
+        sha512 = "FVhkL8KIgk0gPJV136Sl0/t3LD3qDngIRqJVNPIbATVHagkLVsuJM6+BcdWLxoMUCtwHIyWqgcXn1Oa/DVSUEA==";
       };
     };
-    "@lerna/symlink-dependencies-5.5.2" = {
+    "@lerna/symlink-dependencies-5.5.4" = {
       name = "_at_lerna_slash_symlink-dependencies";
       packageName = "@lerna/symlink-dependencies";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/symlink-dependencies/-/symlink-dependencies-5.5.2.tgz";
-        sha512 = "eNIICnlUD1YCiIY50O2TKHkxXCF4rYAFOCVWTiUS098tNKLssTPnIQrK3ASKxK9t7srmfcm49LFxNRPjVKjSBw==";
+        url = "https://registry.npmjs.org/@lerna/symlink-dependencies/-/symlink-dependencies-5.5.4.tgz";
+        sha512 = "BfOcATr0TreXRfIhIRvgGCT2o8uEqrwVLo8edCQICeqgju19fFn22Qmyb8LW+LMJjBUuSkpJDqqamQ6nj3Ch2A==";
       };
     };
-    "@lerna/temp-write-5.5.2" = {
+    "@lerna/temp-write-5.5.4" = {
       name = "_at_lerna_slash_temp-write";
       packageName = "@lerna/temp-write";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/temp-write/-/temp-write-5.5.2.tgz";
-        sha512 = "K/9L+25qIw4qw/SSLxwfAWzaUE3luqGTusd3x934Hg2sBQVX28xddwaZlasQ6qen7ETp6Ec9vSVWF2ffWTxKJg==";
+        url = "https://registry.npmjs.org/@lerna/temp-write/-/temp-write-5.5.4.tgz";
+        sha512 = "cJy9f9uSvnPxfc2a1ARapGLJXllQlJKKb0idi8aA3ylvgDA7grfKIDPdkf6cBcpPAq8aixDq9GdCZ6oLKdISeA==";
       };
     };
-    "@lerna/timer-5.5.2" = {
+    "@lerna/timer-5.5.4" = {
       name = "_at_lerna_slash_timer";
       packageName = "@lerna/timer";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/timer/-/timer-5.5.2.tgz";
-        sha512 = "QcnMFwcP7xlT9DH4oGVuDYuSOfpAghG4wj7D8vN1GhJFd9ueDCzTFJpFRd6INacIbESBNMjq5WuTeNdxcDo8Fg==";
+        url = "https://registry.npmjs.org/@lerna/timer/-/timer-5.5.4.tgz";
+        sha512 = "B3eesmrNaw64Svo2pkmCtBVIJbomegiOMrdxFkZrf8ugTKwobn3KSZZkdbN+hjq8SKpRz3XgtjAuSFUzdg8c3A==";
       };
     };
-    "@lerna/validation-error-5.5.2" = {
+    "@lerna/validation-error-5.5.4" = {
       name = "_at_lerna_slash_validation-error";
       packageName = "@lerna/validation-error";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/validation-error/-/validation-error-5.5.2.tgz";
-        sha512 = "ZffmtrgOkihUxpho529rDI0llDV9YFNJqh0qF2+doFePeTtFKkFVFHZvxP9hPZPMOLypX9OHwCVfMaTlIpIjjA==";
+        url = "https://registry.npmjs.org/@lerna/validation-error/-/validation-error-5.5.4.tgz";
+        sha512 = "FUC3x40zBAu0ny1AWXT38LOVRaSJkjdAv9GiYLu9sx+7T7X18q38zPFyVPIIhrrTJsNNWkro/NTA7r4/BcdvoQ==";
       };
     };
-    "@lerna/version-5.5.2" = {
+    "@lerna/version-5.5.4" = {
       name = "_at_lerna_slash_version";
       packageName = "@lerna/version";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/version/-/version-5.5.2.tgz";
-        sha512 = "MMO0rnC9Y8JQEl6+XJMu0JM/bWpe6mGNhQJ8C9W1hkpMwxrizhcoEFb9Vq/q/tw7DjCVc3inrb/5s50cRmrmtg==";
+        url = "https://registry.npmjs.org/@lerna/version/-/version-5.5.4.tgz";
+        sha512 = "J39m2KfhkkDzfCUjnC2+UbBrWBRs1TkrvFlHFbb8wHUOY5bs+dj5RLyUchF/VJOYFSJXr8LLQFdMPeptF2wItg==";
       };
     };
-    "@lerna/write-log-file-5.5.2" = {
+    "@lerna/write-log-file-5.5.4" = {
       name = "_at_lerna_slash_write-log-file";
       packageName = "@lerna/write-log-file";
-      version = "5.5.2";
+      version = "5.5.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@lerna/write-log-file/-/write-log-file-5.5.2.tgz";
-        sha512 = "eeW10lriUl3w6WXtYk30z4rZB77QXeQCkLgSMv6Rqa7AMCTZNPhIBJQ0Nkmxo8LaFSWMhin1pLhHTYdqcsaFLA==";
+        url = "https://registry.npmjs.org/@lerna/write-log-file/-/write-log-file-5.5.4.tgz";
+        sha512 = "PDdVuWHLkMw6ygP1hKTciphmYKRDTmNJASxVlxxOv9UkZe7QQvfke0i/OXNPRZHJK7eKCtv2Zu91amE8qCjVNw==";
       };
     };
     "@lezer/common-0.15.12" = {
@@ -7609,22 +7609,22 @@ let
         sha512 = "7dqywvVudPSrRCW5nTHpHgeWnbBtz8cFkOuKrecm6ih+oO9ciydhWt6OF7HlqupRRmB8Q/gECVdB9LMfToJbRg==";
       };
     };
-    "@nrwl/cli-14.7.17" = {
+    "@nrwl/cli-14.8.1" = {
       name = "_at_nrwl_slash_cli";
       packageName = "@nrwl/cli";
-      version = "14.7.17";
+      version = "14.8.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@nrwl/cli/-/cli-14.7.17.tgz";
-        sha512 = "ovzGpWnTrmFXX5TEV2VzBUz8oPLoPkqtGKpdvlHvnd0UADQUpmNxoSY7mzHclDLRMyb6MWnVKqlJiypTG/p9iw==";
+        url = "https://registry.npmjs.org/@nrwl/cli/-/cli-14.8.1.tgz";
+        sha512 = "s2hKgfYXW77BFzpbm2zV5vb+L0Ke4G7tXXHAH6Y+OKBgMOKO8I0eceVF/tvQ1xNzwSBJSP7/pk1Bm6y1jx0V/Q==";
       };
     };
-    "@nrwl/tao-14.7.17" = {
+    "@nrwl/tao-14.8.1" = {
       name = "_at_nrwl_slash_tao";
       packageName = "@nrwl/tao";
-      version = "14.7.17";
+      version = "14.8.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@nrwl/tao/-/tao-14.7.17.tgz";
-        sha512 = "35IPDtv4hdkmDvLuQ/Q5AaDACgsznpmj3+/SitL1U/vYpFUcAPUrPznL3QK4TuvL3IeCLwYaYO0NCZotDEQi4g==";
+        url = "https://registry.npmjs.org/@nrwl/tao/-/tao-14.8.1.tgz";
+        sha512 = "4HfYTollo0njRkFOhm94rmlI7Dra7OC53jMQu0LYc7hZ6rNhb1TVNlf1cu54bQaGs/EW9l0tlBJbWYV66NUX+g==";
       };
     };
     "@oclif/command-1.8.0" = {
@@ -9625,6 +9625,24 @@ let
         sha512 = "T7VNNlYVM1SgQ+VsMYhnDkcGmWhQdL0bDyGm5TlQ3GBXnJscEClUUOKduWTmm2zCnvNLC1hc3JpuXjs/nFOc5w==";
       };
     };
+    "@solidity-parser/parser-0.13.2" = {
+      name = "_at_solidity-parser_slash_parser";
+      packageName = "@solidity-parser/parser";
+      version = "0.13.2";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@solidity-parser/parser/-/parser-0.13.2.tgz";
+        sha512 = "RwHnpRnfrnD2MSPveYoPh8nhofEvX7fgjHk1Oq+NNvCcLx4r1js91CO9o+F/F3fBzOCyvm8kKRTriFICX/odWw==";
+      };
+    };
+    "@solidity-parser/parser-0.14.3" = {
+      name = "_at_solidity-parser_slash_parser";
+      packageName = "@solidity-parser/parser";
+      version = "0.14.3";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/@solidity-parser/parser/-/parser-0.14.3.tgz";
+        sha512 = "29g2SZ29HtsqA58pLCtopI1P/cPy5/UAzlcAXO6T/CNJimG6yA8kx4NaseMyJULiC+TEs02Y9/yeHzClqoA0hw==";
+      };
+    };
     "@sqltools/formatter-1.2.3" = {
       name = "_at_sqltools_slash_formatter";
       packageName = "@sqltools/formatter";
@@ -11011,13 +11029,13 @@ let
         sha512 = "rjaYQ9b9y/VFGOpqBEXRavc3jh0a+e6evAbI31tMda8VlPaSy0AZJfXsvmIe3wklc7W6C3zCSfleuMXR7NOyXw==";
       };
     };
-    "@types/inquirer-8.2.3" = {
+    "@types/inquirer-8.2.4" = {
       name = "_at_types_slash_inquirer";
       packageName = "@types/inquirer";
-      version = "8.2.3";
+      version = "8.2.4";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@types/inquirer/-/inquirer-8.2.3.tgz";
-        sha512 = "ZlBqD+8WIVNy3KIVkl+Qne6bGLW2erwN0GJXY9Ri/9EMbyupee3xw3H0Mmv5kJoLyNpfd/oHlwKxO0DUDH7yWA==";
+        url = "https://registry.npmjs.org/@types/inquirer/-/inquirer-8.2.4.tgz";
+        sha512 = "Pxxx3i3AyK7vKAj3LRM/vF7ETcHKiLJ/u5CnNgbz/eYj/vB3xGAYtRxI5IKtq0hpe5iFHD22BKV3n6WHUu0k4Q==";
       };
     };
     "@types/is-empty-1.2.1" = {
@@ -11182,13 +11200,13 @@ let
         sha512 = "0d5Wd09ItQWH1qFbEyQ7oTQ3GZrMfth5JkbN3EvTKLXcHLRDSXeLnlvlOn0wvxVIwK5o2M8JzP/OWz7T3NRsbw==";
       };
     };
-    "@types/lodash-4.14.185" = {
+    "@types/lodash-4.14.186" = {
       name = "_at_types_slash_lodash";
       packageName = "@types/lodash";
-      version = "4.14.185";
+      version = "4.14.186";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@types/lodash/-/lodash-4.14.185.tgz";
-        sha512 = "evMDG1bC4rgQg4ku9tKpuMh5iBNEwNa3tf9zRHdP1qlv+1WUg44xat4IxCE14gIpZRGUUWAx2VhItCZc25NfMA==";
+        url = "https://registry.npmjs.org/@types/lodash/-/lodash-4.14.186.tgz";
+        sha512 = "eHcVlLXP0c2FlMPm56ITode2AgLMSa6aJ05JTTbYbI+7EMkCEE5qk2E41d5g2lCVTqRe0GnnRFurmlCsDODrPw==";
       };
     };
     "@types/long-4.0.2" = {
@@ -12307,40 +12325,40 @@ let
         sha512 = "hHqer2mcdVC0eYnVNbWyi28AlGOPb2vjH3lP3/Bc8Lc8BjhMsDwFMm7WhoP5C1+cfbr/QJ6Er3H/L08wznXxfg==";
       };
     };
-    "@vercel/build-utils-5.5.2" = {
+    "@vercel/build-utils-5.5.3" = {
       name = "_at_vercel_slash_build-utils";
       packageName = "@vercel/build-utils";
-      version = "5.5.2";
+      version = "5.5.3";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/build-utils/-/build-utils-5.5.2.tgz";
-        sha512 = "v78d348AhyZRMc3i4mOuILLnRCWaE1joAiYBlZMbVVkpALob7tvTdiaDHPmq5o+Ka6g14QdlKaoiaMqPF7oESQ==";
+        url = "https://registry.npmjs.org/@vercel/build-utils/-/build-utils-5.5.3.tgz";
+        sha512 = "T4MYD87rwocybIQzv4giRFYiisQqFLZOsPXn5tglQfnsB0DJM47l8VW9oFgGX2cJyp/px7C/ovdLrhwY/XWhYQ==";
       };
     };
-    "@vercel/go-2.2.10" = {
+    "@vercel/go-2.2.11" = {
       name = "_at_vercel_slash_go";
       packageName = "@vercel/go";
-      version = "2.2.10";
+      version = "2.2.11";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/go/-/go-2.2.10.tgz";
-        sha512 = "XZM6ug2QpNWpn/IiwW1eXLL6yHT8aRo/p4Wr6FV4mnws4grg0xzZaTHX2qIaswtniU9wGnJN6Bx/6pGbADgUzg==";
+        url = "https://registry.npmjs.org/@vercel/go/-/go-2.2.11.tgz";
+        sha512 = "ZxnbUfdigJTL8XzwHZuTEKFj0xPJRoxdPbVou0Afi9pMuTvkDtaIA87tlTHssK18J7joAn8lh8yq5NjAFZvUzw==";
       };
     };
-    "@vercel/hydrogen-0.0.23" = {
+    "@vercel/hydrogen-0.0.24" = {
       name = "_at_vercel_slash_hydrogen";
       packageName = "@vercel/hydrogen";
-      version = "0.0.23";
+      version = "0.0.24";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/hydrogen/-/hydrogen-0.0.23.tgz";
-        sha512 = "st3F1v2Gyoj1rwMNeTge+la7YzDV3f71JiKOns0mxQ0kvNeULztHo1KAz2mVZtCx4rLFEyO9LDgVVMED29/d2Q==";
+        url = "https://registry.npmjs.org/@vercel/hydrogen/-/hydrogen-0.0.24.tgz";
+        sha512 = "BF2mHkYInHd4Dcpu2bLuD0GokzVdRPEh92w6yjAltYsPYeMzd5R4kjCP6KlP+MPuje0kyVyNosuOBvURLul99A==";
       };
     };
-    "@vercel/next-3.2.0" = {
+    "@vercel/next-3.2.1" = {
       name = "_at_vercel_slash_next";
       packageName = "@vercel/next";
-      version = "3.2.0";
+      version = "3.2.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/next/-/next-3.2.0.tgz";
-        sha512 = "SyLXb9sldKh/iFyW+dLGXSRkGIidGubTgpIHISDRPgqZNeeh+qEZap0vRXCTz8Rz5PJKCDFBLSdi+PuZdYBAqA==";
+        url = "https://registry.npmjs.org/@vercel/next/-/next-3.2.1.tgz";
+        sha512 = "C231pDl7ZhdfolqSSRqx2aYwytDHjhGd5xJEXkx/cyKOGjH+766DGTKxC6ZgEDuK/O34PlxzTLm2TetCaaeThg==";
       };
     };
     "@vercel/nft-0.22.1" = {
@@ -12352,13 +12370,13 @@ let
         sha512 = "lYYZIoxRurqDOSoVIdBicGnpUIpfyaS5qVjdPq+EfI285WqtZK3NK/dyCkiyBul+X2U2OEhRyeMdXPCHGJbohw==";
       };
     };
-    "@vercel/node-2.5.20" = {
+    "@vercel/node-2.5.21" = {
       name = "_at_vercel_slash_node";
       packageName = "@vercel/node";
-      version = "2.5.20";
+      version = "2.5.21";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/node/-/node-2.5.20.tgz";
-        sha512 = "sK6VUPZyA+EJxDmhw0rq39NHGHs0Vx5Ob/4azK9StCZYeQgGyUi4d/7eRXGQs4nIL94oji9MVj1pMj3dlVDbsQ==";
+        url = "https://registry.npmjs.org/@vercel/node/-/node-2.5.21.tgz";
+        sha512 = "sJajTZYCDl4euWHuOgL5xzR7eLyi5Xv58j/QgI0tkOhMrREpqW9Jv2K2eSRDDuPDMbUgqqK14LodHApLlenizA==";
       };
     };
     "@vercel/node-bridge-3.0.0" = {
@@ -12370,31 +12388,31 @@ let
         sha512 = "TNQK6cufwrhd8ASDk5YHHenH8Xhp9sY8xUjOTKnQQI37KLk+Sw2HlHhT5rzUFN23ahosUlkY8InwtYUmSNb9kw==";
       };
     };
-    "@vercel/python-3.1.19" = {
+    "@vercel/python-3.1.20" = {
       name = "_at_vercel_slash_python";
       packageName = "@vercel/python";
-      version = "3.1.19";
+      version = "3.1.20";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/python/-/python-3.1.19.tgz";
-        sha512 = "yJy32rIU/cufJyZEtVpbJFYQ2daYx/pHa9XaDYnjGI8pyRe4dTf2zhwX6BpAZjJtJYPyGLlCiGY/B9N0EO/vtw==";
+        url = "https://registry.npmjs.org/@vercel/python/-/python-3.1.20.tgz";
+        sha512 = "Sp5+wpDoFXnjxLqrYLKnWy+EObmehGzCDfaJjT2QMBv0peghUK+FE/qv1wStl+l3uQr2Ont65/9PUjwTtuRuXw==";
       };
     };
-    "@vercel/redwood-1.0.28" = {
+    "@vercel/redwood-1.0.29" = {
       name = "_at_vercel_slash_redwood";
       packageName = "@vercel/redwood";
-      version = "1.0.28";
+      version = "1.0.29";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/redwood/-/redwood-1.0.28.tgz";
-        sha512 = "hkMQHzi8HxBaLyBV6jJzRZSYlimVUSgmsf7xqRnMYclYKsW9oB/OYQ//vIBec8yeUSb3STeIN0isYIhF2SorDg==";
+        url = "https://registry.npmjs.org/@vercel/redwood/-/redwood-1.0.29.tgz";
+        sha512 = "kyF3idmdlnDvueItceSYXIeGslgmN6U4RCpJXMCrHOvuNFIEIMj/NB45HEqTJsWY0ZYF14ok52R6/IXi0yH+IQ==";
       };
     };
-    "@vercel/remix-1.0.29" = {
+    "@vercel/remix-1.0.30" = {
       name = "_at_vercel_slash_remix";
       packageName = "@vercel/remix";
-      version = "1.0.29";
+      version = "1.0.30";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/remix/-/remix-1.0.29.tgz";
-        sha512 = "HAA/yDlfXFHrmuKrILnSnAxlTqP2Y4v5f8tgbdS2e511r9SWdtleolKgj2s27nsorc+eNtSp6gJ/tWzXnw6tcg==";
+        url = "https://registry.npmjs.org/@vercel/remix/-/remix-1.0.30.tgz";
+        sha512 = "PV5/QozRE/xdSYVRm7BmEVHCxXk4HpmtH5SRqwP20rlBclOkbPwObq+2l8ra9pV0YldDpuRtap8DQ0lFZcp0Yg==";
       };
     };
     "@vercel/routing-utils-2.0.2" = {
@@ -12406,22 +12424,22 @@ let
         sha512 = "Ach23n7fjhVVRplBVDmSlJ0E1rJTOxuQdqJfyuC6yGQl5ykmfarCXfjrLFCgeujqmQwAU9q0PR3K6HVOaAmbfg==";
       };
     };
-    "@vercel/ruby-1.3.36" = {
+    "@vercel/ruby-1.3.37" = {
       name = "_at_vercel_slash_ruby";
       packageName = "@vercel/ruby";
-      version = "1.3.36";
+      version = "1.3.37";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/ruby/-/ruby-1.3.36.tgz";
-        sha512 = "/+ZVyGQeHFMIRX7aIgcXNnMpqQ5D8CLaIh7TN3Yexietd86e2E6mIl7pg+nj6vXI0X69NPFkBsoDacQMCT2ABg==";
+        url = "https://registry.npmjs.org/@vercel/ruby/-/ruby-1.3.37.tgz";
+        sha512 = "bcfnuk2a/xzizFpFN9NFnEhO3JpmOj8uKzUciPMhMXrLulQoSRXEHl3MTbtFomoRxcyYjK1rRSNX5rXLZ0S+Zw==";
       };
     };
-    "@vercel/static-build-1.0.28" = {
+    "@vercel/static-build-1.0.29" = {
       name = "_at_vercel_slash_static-build";
       packageName = "@vercel/static-build";
-      version = "1.0.28";
+      version = "1.0.29";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@vercel/static-build/-/static-build-1.0.28.tgz";
-        sha512 = "LxxCCk/+0evtNsZzgiQImd2Hs766GBfrow9oDRDn9luVdlDVqBru1Fobc0jrdaoRdt7kQJJykpSmKbLd0foLsg==";
+        url = "https://registry.npmjs.org/@vercel/static-build/-/static-build-1.0.29.tgz";
+        sha512 = "MyOkwHuuIN0D4pCHHKIaoUqRUjeR+nbTFLAtdeLJzHPS3AkW3Vt8KsNWtDGDp1KcceDuwdwg9wNyE97dInbetA==";
       };
     };
     "@vercel/static-config-2.0.3" = {
@@ -13693,13 +13711,13 @@ let
         sha512 = "GpSwvyXOcOOlV70vbnzjj4fW5xW/FdUF6nQEt1ENy7m4ZCczi1+/buVUPAqmGfqznsORNFzUMjctTIp8a9tuCQ==";
       };
     };
-    "@yarnpkg/parsers-3.0.0-rc.21" = {
+    "@yarnpkg/parsers-3.0.0-rc.22" = {
       name = "_at_yarnpkg_slash_parsers";
       packageName = "@yarnpkg/parsers";
-      version = "3.0.0-rc.21";
+      version = "3.0.0-rc.22";
       src = fetchurl {
-        url = "https://registry.npmjs.org/@yarnpkg/parsers/-/parsers-3.0.0-rc.21.tgz";
-        sha512 = "aM82UlEU12+grklXCyGnMXMqChrW8BDI6DZuw2JjijLyErEqZ/9MjEyYhcn+oz8bKSvudEAe8ygRzkt1cVMOtQ==";
+        url = "https://registry.npmjs.org/@yarnpkg/parsers/-/parsers-3.0.0-rc.22.tgz";
+        sha512 = "GAWDjXduYBUVmOzlj3X0OwTQ1BV4ZeDdgw8yXST3K0lB95drWEGxa1at0v7BmHDyK2y1F1IJufc8N4yrcuXjWg==";
       };
     };
     "@zeit/schemas-2.21.0" = {
@@ -14890,6 +14908,24 @@ let
         sha512 = "Ydgbey4zqUmmNN2i2OVeVHXig3PxHRbok2X6B2Sogmb92JzZUFfTL806dT7os6tBL1peXItfeFt76CP3zsoXUg==";
       };
     };
+    "antlr4-4.7.1" = {
+      name = "antlr4";
+      packageName = "antlr4";
+      version = "4.7.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/antlr4/-/antlr4-4.7.1.tgz";
+        sha512 = "haHyTW7Y9joE5MVs37P2lNYfU2RWBLfcRDD8OWldcdZm5TiCE91B5Xl1oWSwiDUSd4rlExpt2pu1fksYQjRBYQ==";
+      };
+    };
+    "antlr4ts-0.5.0-dev" = {
+      name = "antlr4ts";
+      packageName = "antlr4ts";
+      version = "0.5.0-dev";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/antlr4ts/-/antlr4ts-0.5.0-dev.tgz";
+        sha512 = "FXZRGC53ZejWLOMzxJ6IpgmGYNzBYeaoN5FBQe2Y6+iEA+JFNZz+J67TF84ajksmzVX8BUi+Ytx7oih+BWtA8A==";
+      };
+    };
     "any-observable-0.3.0" = {
       name = "any-observable";
       packageName = "any-observable";
@@ -16060,6 +16096,15 @@ let
         sha512 = "Q+JC7Whu8HhmTdBph/Tq59IoRtoy6KAm5zzPv00WdujX82lbAL8K7WVjne7vdCsAmbF4AYaDOPyO3k0kl8qIrw==";
       };
     };
+    "ast-parents-0.0.1" = {
+      name = "ast-parents";
+      packageName = "ast-parents";
+      version = "0.0.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/ast-parents/-/ast-parents-0.0.1.tgz";
+        sha512 = "XHusKxKz3zoYk1ic8Un640joHbFMhbqneyoZfoKnEGtf2ey9Uh/IdpcQplODdO/kENaMIWsD0nJm4+wX3UNLHA==";
+      };
+    };
     "ast-types-0.12.1" = {
       name = "ast-types";
       packageName = "ast-types";
@@ -18805,6 +18850,15 @@ let
         sha512 = "7sWsQlYL2rGLy2IWm8WL8DCTJvYLc/qlOnsakDac87SOoCd16WLsaAMdCiAqsTNHIe+SXfaqyxyo6THoWqs8WQ==";
       };
     };
+    "browser-stdout-1.3.0" = {
+      name = "browser-stdout";
+      packageName = "browser-stdout";
+      version = "1.3.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/browser-stdout/-/browser-stdout-1.3.0.tgz";
+        sha512 = "7Rfk377tpSM9TWBEeHs0FlDZGoAIei2V/4MdZJoFMBFAK6BqLpxAIUepGRHGdPFgGsLb02PXovC4qddyHvQqTg==";
+      };
+    };
     "browser-stdout-1.3.1" = {
       name = "browser-stdout";
       packageName = "browser-stdout";
@@ -20120,13 +20174,13 @@ let
         sha512 = "bsTwuIg/BZZK/vreVTYYbSWoe2F+71P7K5QGEX+pT250DZbfU1MQ5prOKpPR+LL6uWKK3KMwMCAS74QB3Um1uw==";
       };
     };
-    "caniuse-lite-1.0.30001412" = {
+    "caniuse-lite-1.0.30001414" = {
       name = "caniuse-lite";
       packageName = "caniuse-lite";
-      version = "1.0.30001412";
+      version = "1.0.30001414";
       src = fetchurl {
-        url = "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001412.tgz";
-        sha512 = "+TeEIee1gS5bYOiuf+PS/kp2mrXic37Hl66VY6EAfxasIk5fELTktK2oOezYed12H8w7jt3s512PpulQidPjwA==";
+        url = "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001414.tgz";
+        sha512 = "t55jfSaWjCdocnFdKQoO+d2ct9C59UZg4dY3OnUlSZ447r8pUtIKdp0hpAzrGFultmTC+Us+KpKi4GZl/LXlFg==";
       };
     };
     "canvas-2.10.1" = {
@@ -20291,22 +20345,22 @@ let
         sha512 = "eyrF0jiFpY+3drT6383f1qhkbGsLSifNAjA61IUjZjmLCWjItY6LB9ft9YhoDgwfmclB2zhu51Lc7+95b8NRAg==";
       };
     };
-    "cdk8s-2.4.39" = {
+    "cdk8s-2.5.2" = {
       name = "cdk8s";
       packageName = "cdk8s";
-      version = "2.4.39";
+      version = "2.5.2";
       src = fetchurl {
-        url = "https://registry.npmjs.org/cdk8s/-/cdk8s-2.4.39.tgz";
-        sha512 = "OhCsV8bh2dm2Fp8lhCgYEzHQolvXjQBBb+R9LDnsIDXiTFOHXhYQUlmI/K2jofWgxUlZ+Sm8PSMjygsJkj+GLQ==";
+        url = "https://registry.npmjs.org/cdk8s/-/cdk8s-2.5.2.tgz";
+        sha512 = "ca/T/pNQ+iHIWM3shjAqesyNFv4uD4V2sQPmZHk3X1jJJlXxaVY4SXTJHLf+CfE/nIQkU9BbUzlRfdttHMgydA==";
       };
     };
-    "cdk8s-plus-22-2.0.0-rc.132" = {
+    "cdk8s-plus-22-2.0.0-rc.133" = {
       name = "cdk8s-plus-22";
       packageName = "cdk8s-plus-22";
-      version = "2.0.0-rc.132";
+      version = "2.0.0-rc.133";
       src = fetchurl {
-        url = "https://registry.npmjs.org/cdk8s-plus-22/-/cdk8s-plus-22-2.0.0-rc.132.tgz";
-        sha512 = "zJkgHq7QJYAdVfg6PJkZZ9rbNgQ5o7DiItlacNNLv4dHh+WbM0Qayilj9+PniT8ebHsrDOTlSX/Wwm+tEEXEXA==";
+        url = "https://registry.npmjs.org/cdk8s-plus-22/-/cdk8s-plus-22-2.0.0-rc.133.tgz";
+        sha512 = "RprMyyZNT48COsgmdUaQEBUkIlkMZ8FxQ3BPbM5EgS5/SKxlOjaNCfXNnsoyD//VBCLHRCW6zBvoa7Gfgk8P0A==";
       };
     };
     "cdktf-0.12.2" = {
@@ -22334,6 +22388,15 @@ let
         sha512 = "wPMUt6FnH2yzG95SA6mzjQOEKUU3aLaDEmzs1ti+1E9h+CsrZghRlqEM/EJ4KscsQVG8uNN4uVreUeT8+drlgg==";
       };
     };
+    "commander-2.18.0" = {
+      name = "commander";
+      packageName = "commander";
+      version = "2.18.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/commander/-/commander-2.18.0.tgz";
+        sha512 = "6CYPa+JP2ftfRU2qkDK+UTVeQYosOg/2GbcjIcKPHfinyOLPVGXu/ovN86RP49Re5ndJK1N0kuiidFFuepc4ZQ==";
+      };
+    };
     "commander-2.19.0" = {
       name = "commander";
       packageName = "commander";
@@ -23036,13 +23099,13 @@ let
         sha512 = "xFxOwqIzR/e1k1gLiWEophSCMqXcwVHIH7akf7b/vxcUeGunlj3hvZaaqxwHsTgn+IndtkQJgSztIDWeumWJDQ==";
       };
     };
-    "constructs-10.1.115" = {
+    "constructs-10.1.116" = {
       name = "constructs";
       packageName = "constructs";
-      version = "10.1.115";
+      version = "10.1.116";
       src = fetchurl {
-        url = "https://registry.npmjs.org/constructs/-/constructs-10.1.115.tgz";
-        sha512 = "pX3LI9Tf9ltsf0Qm7RCTdht0seLi4mLwjLuQ0znvzk2S88dWIKZdhzjI2zraN2kjY1a3fByYWg4aK8/St3sS+Q==";
+        url = "https://registry.npmjs.org/constructs/-/constructs-10.1.116.tgz";
+        sha512 = "FFdxdNZo5zP82WX9/aDSd5KerHpTBVTnFd/U5qTiQB4YMpAm7UsYIuf2h0fovRRjHFC6dHX/oCGgF9+WT2RCtg==";
       };
     };
     "consume-http-header-1.0.0" = {
@@ -23802,13 +23865,13 @@ let
         sha512 = "H/2gurFWVi7xXvCyvsWRLCMekl4tITJcX0QEsDMpzxtuxDyM59xLatYNg4s/k9AA/HdtCYfj2su8mgA0GSDLDA==";
       };
     };
-    "cosmiconfig-typescript-loader-4.1.0" = {
+    "cosmiconfig-typescript-loader-4.1.1" = {
       name = "cosmiconfig-typescript-loader";
       packageName = "cosmiconfig-typescript-loader";
-      version = "4.1.0";
+      version = "4.1.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/cosmiconfig-typescript-loader/-/cosmiconfig-typescript-loader-4.1.0.tgz";
-        sha512 = "HbWIuR5O+XO5Oj9SZ5bzgrD4nN+rfhrm2PMb0FVx+t+XIvC45n8F0oTNnztXtspWGw0i2IzHaUWFD5LzV1JB4A==";
+        url = "https://registry.npmjs.org/cosmiconfig-typescript-loader/-/cosmiconfig-typescript-loader-4.1.1.tgz";
+        sha512 = "9DHpa379Gp0o0Zefii35fcmuuin6q92FnLDffzdZ0l9tVd3nEobG3O+MZ06+kuBvFTSVScvNb/oHA13Nd4iipg==";
       };
     };
     "count-trailing-zeros-1.0.1" = {
@@ -27150,6 +27213,15 @@ let
         sha512 = "VzVc42hMZbYU9Sx/ltb7KYuQ6pqAw+cbFWVy4XKdkuEL2CFaRLGEnISPs7YdzaUGpi+CpIqvRmu7hPQ4T7EQ5w==";
       };
     };
+    "diff-3.3.1" = {
+      name = "diff";
+      packageName = "diff";
+      version = "3.3.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/diff/-/diff-3.3.1.tgz";
+        sha512 = "MKPHZDMB0o6yHyDryUOScqZibp914ksXwAMYMTHj6KO8UeKsRYNJD3oNCKjTqZon+V488P7N/HzXF8t7ZR95ww==";
+      };
+    };
     "diff-3.5.0" = {
       name = "diff";
       packageName = "diff";
@@ -28392,13 +28464,13 @@ let
         sha512 = "FkEZNFViUem3P0RLYbZkUjC8LUFIK+wKq09GHoOITSJjfDAVQv964hwaNseTTWt58sITQX3/5fHNYcTefqaCWw==";
       };
     };
-    "electron-to-chromium-1.4.266" = {
+    "electron-to-chromium-1.4.268" = {
       name = "electron-to-chromium";
       packageName = "electron-to-chromium";
-      version = "1.4.266";
+      version = "1.4.268";
       src = fetchurl {
-        url = "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.4.266.tgz";
-        sha512 = "saJTYECxUSv7eSpnXw0XIEvUkP9x4s/x2mm3TVX7k4rIFS6f5TjBih1B5h437WzIhHQjid+d8ouQzPQskMervQ==";
+        url = "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.4.268.tgz";
+        sha512 = "PO90Bv++vEzdln+eA9qLg1IRnh0rKETus6QkTzcFm5P3Wg3EQBZud5dcnzkpYXuIKWBjKe5CO8zjz02cicvn1g==";
       };
     };
     "electrum-client-git+https://github.com/janoside/electrum-client" = {
@@ -32985,13 +33057,13 @@ let
         sha512 = "d+9na7t9FyH8gBJoNDSi28mE4NgQVGGvxQ4aHtFRetjyh5SXjuus+V5EZaxFmFdXVemSOrx0lsgEl/ZMjnOWJA==";
       };
     };
-    "flow-parser-0.187.1" = {
+    "flow-parser-0.188.0" = {
       name = "flow-parser";
       packageName = "flow-parser";
-      version = "0.187.1";
+      version = "0.188.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/flow-parser/-/flow-parser-0.187.1.tgz";
-        sha512 = "ZvlTeakTTMmYGukt4EIQtLEp4ie45W+jK325uukGgiqFg2Rl7TdpOJQbOLUN2xMeGS+WvXaK0uIJ3coPGDXFGQ==";
+        url = "https://registry.npmjs.org/flow-parser/-/flow-parser-0.188.0.tgz";
+        sha512 = "yu/Tc3UOhE0lXZk02MO/69N8RLdZsBtz3R6pBS+GaHiaopAxRcfUHPkqOZnI2BtotaylYTLrZGkIqFC8KqVxXQ==";
       };
     };
     "fluent-ffmpeg-2.1.2" = {
@@ -35866,6 +35938,15 @@ let
         sha512 = "/PiFUa7WIsl48dUeCvhIHnwNmAAzlI/eHoJl0vu3nsFA366JleY7Ff8EVTplZu5kO0MIdZjKTTnzItL61ahbnw==";
       };
     };
+    "growl-1.10.3" = {
+      name = "growl";
+      packageName = "growl";
+      version = "1.10.3";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/growl/-/growl-1.10.3.tgz";
+        sha512 = "hKlsbA5Vu3xsh1Cg3J7jSmX/WaW6A5oBeqzM88oNbCRQFz+zUaXm6yxS4RVytp1scBoJzSYl4YAEOQIt6O8V1Q==";
+      };
+    };
     "growl-1.9.2" = {
       name = "growl";
       packageName = "growl";
@@ -36721,6 +36802,15 @@ let
         sha512 = "DoufbNNOFzwRPy8uecq+j+VCPQ+JyDelHTmSgygrA5TsR8Cbw4Qcir5sGtWiusB4BdT89nmlaVDhSJOqC/33vw==";
       };
     };
+    "he-1.1.1" = {
+      name = "he";
+      packageName = "he";
+      version = "1.1.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/he/-/he-1.1.1.tgz";
+        sha512 = "z/GDPjlRMNOa2XJiB4em8wJpuuBfrFOlYKTZxtpkdr1uPdibHI8rYA3MY0KDObpVyaes0e/aunid/t88ZI2EKA==";
+      };
+    };
     "he-1.2.0" = {
       name = "he";
       packageName = "he";
@@ -41987,13 +42077,13 @@ let
         sha512 = "zAvvzRShVMmUxNRLtbR4HShGEn17kyiED5XSo1CrVu4JzG6I7YEtYO1WrNFe1XTh76Bbi4OoamZm3Um91DPtXg==";
       };
     };
-    "jsii-srcmak-0.1.688" = {
+    "jsii-srcmak-0.1.689" = {
       name = "jsii-srcmak";
       packageName = "jsii-srcmak";
-      version = "0.1.688";
+      version = "0.1.689";
       src = fetchurl {
-        url = "https://registry.npmjs.org/jsii-srcmak/-/jsii-srcmak-0.1.688.tgz";
-        sha512 = "JOJ62n+SPw8X0ImnTYfIZGKu/byXy1yyOpUTBX2Ad8yTPLoQB6016eOirSEq++dU+RqfjjihUb8vaZb1HiHNwA==";
+        url = "https://registry.npmjs.org/jsii-srcmak/-/jsii-srcmak-0.1.689.tgz";
+        sha512 = "LTM65XcIQ+BNXgpoZ9Ue90set7ESlJmJ2FGOA9tif9Ybh9W/Q4jwEHT5ec5h2vh+3fBnEVq617au1Zsq1CC0Yg==";
       };
     };
     "json-bigint-1.0.0" = {
@@ -42329,13 +42419,13 @@ let
         sha512 = "YRZbUnyaJZLZUJSRi2G/MqahCyRv9n/ds+4oIetjDF3jWQA7AG7iSeKTiZiCNqtMZM7HDyt0e/W6lEnoGEmMGA==";
       };
     };
-    "json2jsii-0.3.135" = {
+    "json2jsii-0.3.136" = {
       name = "json2jsii";
       packageName = "json2jsii";
-      version = "0.3.135";
+      version = "0.3.136";
       src = fetchurl {
-        url = "https://registry.npmjs.org/json2jsii/-/json2jsii-0.3.135.tgz";
-        sha512 = "9240tF15g1f2MIhGVc7xuQr8gUlELaYN1f9y+KPGCG8t4tkznL0n8g5vHvr5rgw7pExwX3/e2uy5US0HbkdgFA==";
+        url = "https://registry.npmjs.org/json2jsii/-/json2jsii-0.3.136.tgz";
+        sha512 = "/9p4AtiJ8R6Xau3B8Mq3GMibrCMfwsyyh25imeB5PuFq8RY9dv9VnDPO6Kf3xYPw5YusdBs2SEXQzs4Nc1KXOQ==";
       };
     };
     "json3-3.2.6" = {
@@ -47685,6 +47775,15 @@ let
         sha512 = "fPcI4r2yH02UUgMo308CVzIuXUaRUrBzMvjXX8J4XfcHgX9Y73iB0/VLp+S3TnxnTgIGrQ3BFb7kWGR7kkyS8g==";
       };
     };
+    "mem-1.1.0" = {
+      name = "mem";
+      packageName = "mem";
+      version = "1.1.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/mem/-/mem-1.1.0.tgz";
+        sha512 = "nOBDrc/wgpkd3X/JOhMqYR+/eLqlfLP4oQfoBA6QExIxEl+GU01oyEkwWyueyO8110pUKijtiHGhEmYoOn88oQ==";
+      };
+    };
     "mem-4.3.0" = {
       name = "mem";
       packageName = "mem";
@@ -48468,13 +48567,13 @@ let
         sha512 = "CB/AGk98u50k42kvgaMM94wzBqozSzDDaonKU7P7jwQIuH2RU0TeBqGYJz2WY1UdihhjweivStrJ2JdkdEmcfw==";
       };
     };
-    "micromark-util-sanitize-uri-1.0.0" = {
+    "micromark-util-sanitize-uri-1.1.0" = {
       name = "micromark-util-sanitize-uri";
       packageName = "micromark-util-sanitize-uri";
-      version = "1.0.0";
+      version = "1.1.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/micromark-util-sanitize-uri/-/micromark-util-sanitize-uri-1.0.0.tgz";
-        sha512 = "cCxvBKlmac4rxCGx6ejlIviRaMKZc0fWm5HdCHEeDWRSkn44l6NdYVRyU+0nT1XC72EQJMZV8IPHF+jTr56lAg==";
+        url = "https://registry.npmjs.org/micromark-util-sanitize-uri/-/micromark-util-sanitize-uri-1.1.0.tgz";
+        sha512 = "RoxtuSCX6sUNtxhbmsEFQfWzs8VN7cTctmBPvYivo98xb/kDEoTCtJQX5wyzIYEmk/lvNFTat4hL8oW0KndFpg==";
       };
     };
     "micromark-util-subtokenize-1.0.2" = {
@@ -49350,6 +49449,15 @@ let
         sha512 = "jNt2iEk9FPmZLzL+sm4FNyOIDYXf2wUU6L4Cc8OIKK/kzgMHKPi4YhTZqG4bW4kQVdIv6wutDybRhXfdnujA1Q==";
       };
     };
+    "mocha-4.1.0" = {
+      name = "mocha";
+      packageName = "mocha";
+      version = "4.1.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/mocha/-/mocha-4.1.0.tgz";
+        sha512 = "0RVnjg1HJsXY2YFDoTNzcc1NKhYuXKRrBAG2gDygmJJA136Cs2QlRliZG1mA0ap7cuaT30mw16luAeln+4RiNA==";
+      };
+    };
     "mock-require-3.0.3" = {
       name = "mock-require";
       packageName = "mock-require";
@@ -50674,6 +50782,15 @@ let
         sha512 = "9iN1ka/9zmX1ZvLV9ewJYEk9h7RyRRtqdK0woXcqohu8EWIerfPUjYJPg0ULy0UqP7cslmdGc8xKDJcojlKiaw==";
       };
     };
+    "nethereum-codegen-1.0.24" = {
+      name = "nethereum-codegen";
+      packageName = "nethereum-codegen";
+      version = "1.0.24";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/nethereum-codegen/-/nethereum-codegen-1.0.24.tgz";
+        sha512 = "RauDfuJzLeM3Oq/5pu7ZbfY6sYlt9KwCpSVKvs5CjJ8rlY+87GHS6FlBv3FzaC8DeLRiDYRHMsrv2Nr9J9sKtg==";
+      };
+    };
     "netmask-1.0.6" = {
       name = "netmask";
       packageName = "netmask";
@@ -52042,6 +52159,15 @@ let
         sha512 = "4J0GL+u2Nh6OnhvUKXRr2ZMG4lR8qtLp+kv7UiV00Y+nGiSxtttCyIRHCt5L5BNkXQld/RceYItau3MDOoGiBw==";
       };
     };
+    "npm-package-arg-9.1.2" = {
+      name = "npm-package-arg";
+      packageName = "npm-package-arg";
+      version = "9.1.2";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/npm-package-arg/-/npm-package-arg-9.1.2.tgz";
+        sha512 = "pzd9rLEx4TfNJkovvlBSLGhq31gGu2QDexFPWT19yCDh0JgnRhlBLNo5759N0AJmBk+kQ9Y/hXoLnlgFD+ukmg==";
+      };
+    };
     "npm-packlist-1.4.8" = {
       name = "npm-packlist";
       packageName = "npm-packlist";
@@ -52411,13 +52537,13 @@ let
         sha512 = "90yv+6538zuvUMnN+zCr8LuV6bPFdq50304114vJYJ8RDyK8D5O9Phpbd6SZWgI7PwzmmfN1upeOJlvybDSgCw==";
       };
     };
-    "nx-14.7.17" = {
+    "nx-14.8.1" = {
       name = "nx";
       packageName = "nx";
-      version = "14.7.17";
+      version = "14.8.1";
       src = fetchurl {
-        url = "https://registry.npmjs.org/nx/-/nx-14.7.17.tgz";
-        sha512 = "LLXdz4xeR54Lqw9t3XtOJsBtlwtSexrlIwhWc42GKlv4MHrBOnTp99jTQ/hdP9TpGCU7tvShRQ4ildZJapgRSg==";
+        url = "https://registry.npmjs.org/nx/-/nx-14.8.1.tgz";
+        sha512 = "9fDmK+W6HCOpNrGPllbYdAxpXCEhbSHrO3rWd9th/m393Rc12UrP+QvV8GR8uKOti8A8vSKIT2tQpME0Xf3Xww==";
       };
     };
     "nyc-15.1.0" = {
@@ -53672,13 +53798,13 @@ let
         sha512 = "i5cPvMENpZP8nnqptB6l0pjiOyySj1IISkbM4Hr3yZEDdANo2eezarwZb9NQ8fTh5pRjmgpZdSyIbnn9N3AENw==";
       };
     };
-    "ordered-binary-1.3.0" = {
+    "ordered-binary-1.4.0" = {
       name = "ordered-binary";
       packageName = "ordered-binary";
-      version = "1.3.0";
+      version = "1.4.0";
       src = fetchurl {
-        url = "https://registry.npmjs.org/ordered-binary/-/ordered-binary-1.3.0.tgz";
-        sha512 = "knIeYepTI6BDAzGxqFEDGtI/iGqs57H32CInAIxEvAHG46vk1Di0CEpyc1A7iY39B1mfik3g3KLYwOTNnnMHLA==";
+        url = "https://registry.npmjs.org/ordered-binary/-/ordered-binary-1.4.0.tgz";
+        sha512 = "EHQ/jk4/a9hLupIKxTfUsQRej1Yd/0QLQs3vGvIqg5ZtCYSzNhkzHoZc7Zf4e4kUlDaC3Uw8Q/1opOLNN2OKRQ==";
       };
     };
     "ordered-read-streams-1.0.1" = {
@@ -53735,6 +53861,15 @@ let
         sha512 = "PRT7ZORmwu2MEFt4/fv3Q+mEfN4zetKxufQrkShY2oGvUms9r8otu5HfdyIFHkYXjO7laNsoVGmM2MANfuTA8g==";
       };
     };
+    "os-locale-2.1.0" = {
+      name = "os-locale";
+      packageName = "os-locale";
+      version = "2.1.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/os-locale/-/os-locale-2.1.0.tgz";
+        sha512 = "3sslG3zJbEYcaC4YVAvDorjGxc7tv6KVATnLPZONiljsUncvihe9BQoVCEs0RZ1kmf4Hk9OBqlZfJZWI4GanKA==";
+      };
+    };
     "os-locale-3.1.0" = {
       name = "os-locale";
       packageName = "os-locale";
@@ -57875,6 +58010,15 @@ let
         sha512 = "ILs/WgUYtKBOn3Zh217/PwjCFtUWEKQjcCFJDevri0hGEBwEnnda9aqSLL0/nhCOmQn/UE7M9zLQvThu970ZHw==";
       };
     };
+    "prettier-plugin-solidity-1.0.0-beta.17" = {
+      name = "prettier-plugin-solidity";
+      packageName = "prettier-plugin-solidity";
+      version = "1.0.0-beta.17";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/prettier-plugin-solidity/-/prettier-plugin-solidity-1.0.0-beta.17.tgz";
+        sha512 = "YFkxV/rHi1mphi17/XKcJ9QjZlb+L/J0yY2erix21BZfzPv2BN9dfmSRGr/poDp/FBOFSW+jteP2BCMe7HndVQ==";
+      };
+    };
     "prettier-plugin-svelte-2.7.1" = {
       name = "prettier-plugin-svelte";
       packageName = "prettier-plugin-svelte";
@@ -65822,13 +65966,13 @@ let
         sha512 = "QOcZhborgBHdz3kLOC7aXjU/ELqXdl2lsljVDwzin6NhamIebfbwAmORynptDKqposniQ9yY5cqGgxUQvwlveA==";
       };
     };
-    "smartdc-auth-2.5.8" = {
+    "smartdc-auth-2.5.9" = {
       name = "smartdc-auth";
       packageName = "smartdc-auth";
-      version = "2.5.8";
+      version = "2.5.9";
       src = fetchurl {
-        url = "https://registry.npmjs.org/smartdc-auth/-/smartdc-auth-2.5.8.tgz";
-        sha512 = "hLdVp5vqzrEEJSAQKSmURvBVImQj9oVbp7zBP6JLEmSenUGhc6kl9nrSXUj14JHiQcnKF80eRAWPsdUcV6YXFw==";
+        url = "https://registry.npmjs.org/smartdc-auth/-/smartdc-auth-2.5.9.tgz";
+        sha512 = "tSVRtJPzbFY4Ak8n4bb9nkjyGsFz+db+X+KJUDhojgZkzPXEVaPBgKsnXdrvRyBiOR6geZtqi1LKMRJ8ku8d1g==";
       };
     };
     "smoothscroll-polyfill-0.4.4" = {
@@ -66299,6 +66443,87 @@ let
         sha512 = "csdVyakzHJRyCevY4aZC2Eacda8paf+4nmRGF2N7KxCLKY2Ajn72JsExaQlJQ2BiXJncp44p3T+b80cU+2TTsg==";
       };
     };
+    "sol-digger-0.0.2" = {
+      name = "sol-digger";
+      packageName = "sol-digger";
+      version = "0.0.2";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/sol-digger/-/sol-digger-0.0.2.tgz";
+        sha512 = "oqrw1E/X2WWYUYCzKDM5INDDH2nWOWos4p2Cw2OF52qoZcTDzlKMJQ5pJFXKOCADCg6KggBO5WYE/vNb+kJ0Hg==";
+      };
+    };
+    "sol-explore-1.6.1" = {
+      name = "sol-explore";
+      packageName = "sol-explore";
+      version = "1.6.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/sol-explore/-/sol-explore-1.6.1.tgz";
+        sha512 = "cmwg7l+QLj2LE3Qvwrdo4aPYcNYY425+bN5VPkgCjkO0CiSz33G5vM5BmMZNrfd/6yNGwcm0KtwDJmh5lUElEQ==";
+      };
+    };
+    "solc-0.8.17" = {
+      name = "solc";
+      packageName = "solc";
+      version = "0.8.17";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/solc/-/solc-0.8.17.tgz";
+        sha512 = "Dtidk2XtTTmkB3IKdyeg6wLYopJnBVxdoykN8oP8VY3PQjN16BScYoUJTXFm2OP7P0hXNAqWiJNmmfuELtLf8g==";
+      };
+    };
+    "solhint-3.3.7" = {
+      name = "solhint";
+      packageName = "solhint";
+      version = "3.3.7";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/solhint/-/solhint-3.3.7.tgz";
+        sha512 = "NjjjVmXI3ehKkb3aNtRJWw55SUVJ8HMKKodwe0HnejA+k0d2kmhw7jvpa+MCTbcEgt8IWSwx0Hu6aCo/iYOZzQ==";
+      };
+    };
+    "solidity-comments-extractor-0.0.7" = {
+      name = "solidity-comments-extractor";
+      packageName = "solidity-comments-extractor";
+      version = "0.0.7";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/solidity-comments-extractor/-/solidity-comments-extractor-0.0.7.tgz";
+        sha512 = "wciNMLg/Irp8OKGrh3S2tfvZiZ0NEyILfcRCXCD4mp7SgK/i9gzLfhY2hY7VMCQJ3kH9UB9BzNdibIVMchzyYw==";
+      };
+    };
+    "solium-1.2.5" = {
+      name = "solium";
+      packageName = "solium";
+      version = "1.2.5";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/solium/-/solium-1.2.5.tgz";
+        sha512 = "NuNrm7fp8JcDN/P+SAdM5TVa4wYDtwVtLY/rG4eBOZrC5qItsUhmQKR/YhjszaEW4c8tNUYhkhQcwOsS25znpw==";
+      };
+    };
+    "solium-plugin-security-0.1.1" = {
+      name = "solium-plugin-security";
+      packageName = "solium-plugin-security";
+      version = "0.1.1";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/solium-plugin-security/-/solium-plugin-security-0.1.1.tgz";
+        sha512 = "kpLirBwIq4mhxk0Y/nn5cQ6qdJTI+U1LO3gpoNIcqNaW+sI058moXBe2UiHs+9wvF9IzYD49jcKhFTxcR9u9SQ==";
+      };
+    };
+    "solparse-2.2.8" = {
+      name = "solparse";
+      packageName = "solparse";
+      version = "2.2.8";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/solparse/-/solparse-2.2.8.tgz";
+        sha512 = "Tm6hdfG72DOxD40SD+T5ddbekWglNWjzDRSNq7ZDIOHVsyaJSeeunUuWNj4DE7uDrJK3tGQuX0ZTDZWNYsGPMA==";
+      };
+    };
+    "solparse-exp-jb-2.2.23" = {
+      name = "solparse-exp-jb";
+      packageName = "solparse-exp-jb";
+      version = "2.2.23";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/solparse-exp-jb/-/solparse-exp-jb-2.2.23.tgz";
+        sha512 = "LCU3C6IKrXu+C8ORBuNGD0JHyxhwNsSqF65YqnqGXrCi8KjfOQcrA4gliGZp/E0jtQl43O19as/ay1NnzLvOpQ==";
+      };
+    };
     "sonic-boom-3.2.0" = {
       name = "sonic-boom";
       packageName = "sonic-boom";
@@ -69324,6 +69549,15 @@ let
         sha512 = "Jds2VIYDrlp5ui7t8abHN2bjAu4LV/q4N2KivFPpGH0lrka0BMq/33AmECUXlKPcHigkNaqfXRENFju+rlcy+A==";
       };
     };
+    "supports-color-4.4.0" = {
+      name = "supports-color";
+      packageName = "supports-color";
+      version = "4.4.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/supports-color/-/supports-color-4.4.0.tgz";
+        sha512 = "rKC3+DyXWgK0ZLKwmRsrkyHVZAjNkfzeehuFWdGGcqGDTZFH73+RH6S/RDAAxl9GusSjZSUWYLmT9N5pzXFOXQ==";
+      };
+    };
     "supports-color-5.5.0" = {
       name = "supports-color";
       packageName = "supports-color";
@@ -75868,6 +76102,15 @@ let
         sha512 = "0fuBZj9pMkeJ8OMyIvSGeRaRVhUaJt+yeFxi7a3sz/AbrngQdcxOovMXPgKuieoBSBKS05gXPS88BsWpJZfBkA==";
       };
     };
+    "vscode-languageclient-7.0.0" = {
+      name = "vscode-languageclient";
+      packageName = "vscode-languageclient";
+      version = "7.0.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/vscode-languageclient/-/vscode-languageclient-7.0.0.tgz";
+        sha512 = "P9AXdAPlsCgslpP9pRxYPqkNYV7Xq8300/aZDpO35j1fJm/ncize8iGswzYlcvFw5DQUx4eVk+KvfXdL0rehNg==";
+      };
+    };
     "vscode-languageclient-8.0.0-next.14" = {
       name = "vscode-languageclient";
       packageName = "vscode-languageclient";
@@ -76237,6 +76480,15 @@ let
         sha512 = "8TEXQxlldWAuIODdukIb+TR5s+9Ds40eSJrw+1iDDA9IFORPjMELarNQE3myz5XIkWWpdprmJjm1/SxMlWOC8A==";
       };
     };
+    "vscode-uri-3.0.2" = {
+      name = "vscode-uri";
+      packageName = "vscode-uri";
+      version = "3.0.2";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/vscode-uri/-/vscode-uri-3.0.2.tgz";
+        sha512 = "jkjy6pjU1fxUvI51P+gCsxg1u2n8LSt0W6KrCNQceaziKzff74GoWmjVG46KieVzybO1sttPQmYfrwSHey7GUA==";
+      };
+    };
     "vscode-uri-3.0.6" = {
       name = "vscode-uri";
       packageName = "vscode-uri";
@@ -78740,6 +78992,15 @@ let
         sha512 = "7OGt4xXoWJQh5ulgZ78rKaqY7dNWbjfK+UKxGcIlaM2j7C4fqGchyv8CPvEWdRPrHp6Ula/YU8yGRpYGOHrI+g==";
       };
     };
+    "yargs-10.1.2" = {
+      name = "yargs";
+      packageName = "yargs";
+      version = "10.1.2";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/yargs/-/yargs-10.1.2.tgz";
+        sha512 = "ivSoxqBGYOqQVruxD35+EyCFDYNEFL/Uo6FcOnz+9xZdZzK0Zzw4r4KhbrME1Oo2gOggwJod2MnsdamSG7H9ig==";
+      };
+    };
     "yargs-11.1.1" = {
       name = "yargs";
       packageName = "yargs";
@@ -79010,6 +79271,15 @@ let
         sha512 = "WhzC+xgstid9MbVUktco/bf+KJG+Uu6vMX0LN1sLJvwmbCQVxb4D8LzogobonKycNasCZLdOzTAk1SK7+K7swg==";
       };
     };
+    "yargs-parser-8.1.0" = {
+      name = "yargs-parser";
+      packageName = "yargs-parser";
+      version = "8.1.0";
+      src = fetchurl {
+        url = "https://registry.npmjs.org/yargs-parser/-/yargs-parser-8.1.0.tgz";
+        sha512 = "yP+6QqN8BmrgW2ggLtTbdrOyBNSI7zBa4IykmiV5R1wl1JWNxQvWhMfMdmzIYtKU7oP3OOInY/tl2ov3BDjnJQ==";
+      };
+    };
     "yargs-parser-9.0.2" = {
       name = "yargs-parser";
       packageName = "yargs-parser";
@@ -80472,7 +80742,7 @@ in
       sources."conventional-changelog-angular-5.0.13"
       sources."conventional-commits-parser-3.2.4"
       sources."cosmiconfig-7.0.1"
-      sources."cosmiconfig-typescript-loader-4.1.0"
+      sources."cosmiconfig-typescript-loader-4.1.1"
       sources."create-require-1.1.1"
       sources."cross-spawn-7.0.3"
       sources."dargs-7.0.0"
@@ -80904,7 +81174,7 @@ in
           sources."tslib-2.4.0"
         ];
       })
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."case-1.6.3"
       sources."chainsaw-0.1.0"
       sources."chalk-2.4.2"
@@ -81012,7 +81282,7 @@ in
         ];
       })
       sources."duplexer3-0.1.5"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -83095,7 +83365,7 @@ in
       sources."buffer-5.7.1"
       sources."buffer-from-1.1.2"
       sources."callsites-3.1.0"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."chalk-3.0.0"
       sources."chardet-0.7.0"
       sources."chokidar-3.5.3"
@@ -83114,7 +83384,7 @@ in
       sources."de-indent-1.0.2"
       sources."deepmerge-4.2.2"
       sources."defaults-1.0.3"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."emoji-regex-8.0.0"
       sources."end-of-stream-1.4.4"
       sources."enhanced-resolve-5.10.0"
@@ -84513,7 +84783,7 @@ in
       sources."@types/ejs-3.1.1"
       sources."@types/express-4.17.13"
       sources."@types/express-serve-static-core-4.17.30"
-      sources."@types/inquirer-8.2.3"
+      sources."@types/inquirer-8.2.4"
       (sources."@types/jscodeshift-0.7.2" // {
         dependencies = [
           sources."ast-types-0.12.1"
@@ -84627,7 +84897,7 @@ in
       })
       sources."call-bind-1.0.2"
       sources."camelcase-6.3.0"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."caw-2.0.1"
       sources."chalk-4.1.2"
       sources."chardet-0.7.0"
@@ -84742,7 +85012,7 @@ in
       sources."easy-stack-1.0.1"
       sources."ee-first-1.1.1"
       sources."ejs-3.1.8"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."emoji-regex-8.0.0"
       sources."encodeurl-1.0.2"
       sources."encoding-0.1.13"
@@ -84850,7 +85120,7 @@ in
           sources."which-2.0.2"
         ];
       })
-      sources."flow-parser-0.187.1"
+      sources."flow-parser-0.188.0"
       sources."for-in-1.0.2"
       sources."forwarded-0.2.0"
       sources."fragment-cache-0.2.1"
@@ -85899,7 +86169,7 @@ in
       sources."micromark-util-html-tag-name-1.1.0"
       sources."micromark-util-normalize-identifier-1.0.0"
       sources."micromark-util-resolve-all-1.0.0"
-      sources."micromark-util-sanitize-uri-1.0.0"
+      sources."micromark-util-sanitize-uri-1.1.0"
       sources."micromark-util-subtokenize-1.0.2"
       sources."micromark-util-symbol-1.0.1"
       sources."micromark-util-types-1.0.2"
@@ -86157,7 +86427,7 @@ in
       sources."balanced-match-1.0.2"
       sources."brace-expansion-2.0.1"
       sources."browserslist-4.21.4"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."chalk-2.4.2"
       sources."color-convert-1.9.3"
       sources."color-name-1.1.3"
@@ -86167,7 +86437,7 @@ in
       sources."convert-source-map-1.8.0"
       sources."debug-4.3.4"
       sources."ejs-3.1.6"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."ensure-posix-path-1.1.1"
       sources."escalade-3.1.1"
       sources."escape-string-regexp-1.0.5"
@@ -86554,8 +86824,8 @@ in
     };
     dependencies = [
       sources."browserslist-4.21.4"
-      sources."caniuse-lite-1.0.30001412"
-      sources."electron-to-chromium-1.4.266"
+      sources."caniuse-lite-1.0.30001414"
+      sources."electron-to-chromium-1.4.268"
       sources."escalade-3.1.1"
       sources."fraction.js-4.2.0"
       sources."nanoid-3.3.4"
@@ -87285,10 +87555,10 @@ in
   balanceofsatoshis = nodeEnv.buildNodePackage {
     name = "balanceofsatoshis";
     packageName = "balanceofsatoshis";
-    version = "13.0.1";
+    version = "13.0.2";
     src = fetchurl {
-      url = "https://registry.npmjs.org/balanceofsatoshis/-/balanceofsatoshis-13.0.1.tgz";
-      sha512 = "b9AldeD9waKEeYjmDLd6Vo6VwrD9uMb2+TV7Gdxu2tTm5jXwlPJdnYlkngTe10zx6+CwGbW8wxJbxAEN0+MVRA==";
+      url = "https://registry.npmjs.org/balanceofsatoshis/-/balanceofsatoshis-13.0.2.tgz";
+      sha512 = "DQIE0Rg3wby56Pl/b+A/ZyQ+4ihgKRYaTtaKIlLAlJtH9Rmr04khfbmMCFo4AaEKgMfhukgUDRhwMMhRubWMmw==";
     };
     dependencies = [
       (sources."@alexbosworth/caporal-1.4.4" // {
@@ -90168,10 +90438,10 @@ in
   cdk8s-cli = nodeEnv.buildNodePackage {
     name = "cdk8s-cli";
     packageName = "cdk8s-cli";
-    version = "2.0.122";
+    version = "2.0.123";
     src = fetchurl {
-      url = "https://registry.npmjs.org/cdk8s-cli/-/cdk8s-cli-2.0.122.tgz";
-      sha512 = "hWo3bvzTHBn0IvJFyInXSWrIzqNEBlMW2klyCTLVSNiN7wZR4XQiRjRRw/OdZb4LnOemewYPsLWVD0KbQ32ThQ==";
+      url = "https://registry.npmjs.org/cdk8s-cli/-/cdk8s-cli-2.0.123.tgz";
+      sha512 = "JtpiLHARMazEZQWt/JsGjc0viMdQRgEsxOFxGWUbvYrM41DL4jiRftKb51MALik0AKHZsocKYwVui9f7zfs0wQ==";
     };
     dependencies = [
       sources."@jsii/check-node-1.69.0"
@@ -90188,8 +90458,8 @@ in
       sources."braces-3.0.2"
       sources."camelcase-6.3.0"
       sources."case-1.6.3"
-      sources."cdk8s-2.4.39"
-      sources."cdk8s-plus-22-2.0.0-rc.132"
+      sources."cdk8s-2.5.2"
+      sources."cdk8s-plus-22-2.0.0-rc.133"
       sources."chalk-4.1.2"
       sources."cliui-7.0.4"
       sources."clone-2.1.2"
@@ -90202,7 +90472,7 @@ in
       sources."color-name-1.1.4"
       sources."colors-1.4.0"
       sources."commonmark-0.30.0"
-      sources."constructs-10.1.115"
+      sources."constructs-10.1.116"
       sources."date-format-4.0.14"
       sources."debug-4.3.4"
       sources."decamelize-5.0.1"
@@ -90256,14 +90526,14 @@ in
           sources."yargs-16.2.0"
         ];
       })
-      (sources."jsii-srcmak-0.1.688" // {
+      (sources."jsii-srcmak-0.1.689" // {
         dependencies = [
           sources."fs-extra-9.1.0"
         ];
       })
       sources."json-schema-0.4.0"
       sources."json-schema-traverse-1.0.0"
-      sources."json2jsii-0.3.135"
+      sources."json2jsii-0.3.136"
       sources."jsonfile-6.1.0"
       sources."locate-path-5.0.0"
       sources."log4js-6.6.1"
@@ -90435,7 +90705,7 @@ in
       sources."combined-stream-1.0.8"
       sources."commonmark-0.30.0"
       sources."concat-map-0.0.1"
-      sources."constructs-10.1.115"
+      sources."constructs-10.1.116"
       sources."convert-to-spaces-1.0.2"
       sources."cookie-0.4.2"
       sources."cross-spawn-7.0.3"
@@ -90567,7 +90837,7 @@ in
           sources."yargs-parser-20.2.9"
         ];
       })
-      (sources."jsii-srcmak-0.1.688" // {
+      (sources."jsii-srcmak-0.1.689" // {
         dependencies = [
           sources."fs-extra-9.1.0"
           sources."jsonfile-6.1.0"
@@ -91951,7 +92221,7 @@ in
       sources."callsites-3.1.0"
       sources."camelcase-5.3.1"
       sources."camelcase-keys-6.2.2"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       (sources."chalk-4.1.2" // {
         dependencies = [
           sources."ansi-styles-4.3.0"
@@ -91988,7 +92258,7 @@ in
       sources."domelementtype-1.3.1"
       sources."domhandler-2.4.2"
       sources."domutils-1.7.0"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."emoji-regex-8.0.0"
       sources."entities-1.1.2"
       sources."error-ex-1.3.2"
@@ -95417,7 +95687,7 @@ in
       })
       sources."call-bind-1.0.2"
       sources."camel-case-4.1.2"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."capital-case-1.0.4"
       sources."chalk-2.4.2"
       sources."change-case-4.1.2"
@@ -95475,7 +95745,7 @@ in
           sources."@types/node-16.11.62"
         ];
       })
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."emoji-js-clean-4.0.0"
       sources."emoji-mart-3.0.1"
       sources."emoji-regex-9.2.2"
@@ -96840,7 +97110,7 @@ in
       sources."callsites-3.1.0"
       sources."camelcase-5.3.1"
       sources."camelcase-keys-6.2.2"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."chalk-2.4.2"
       sources."ci-info-2.0.0"
       sources."cli-boxes-2.2.1"
@@ -96870,7 +97140,7 @@ in
         ];
       })
       sources."dot-prop-5.3.0"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."emoji-regex-8.0.0"
       sources."emojilib-2.4.0"
       sources."end-of-stream-1.4.4"
@@ -97540,7 +97810,7 @@ in
       sources."call-bind-1.0.2"
       sources."callsites-3.1.0"
       sources."camelcase-3.0.0"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."chalk-4.1.2"
       sources."chardet-0.7.0"
       (sources."chokidar-2.1.8" // {
@@ -97700,7 +97970,7 @@ in
       sources."each-props-1.3.2"
       sources."ecdsa-sig-formatter-1.0.11"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."emoji-regex-8.0.0"
       sources."encodeurl-1.0.2"
       (sources."encoding-0.1.13" // {
@@ -99425,7 +99695,7 @@ in
       sources."camelcase-5.3.1"
       sources."camelcase-keys-6.2.2"
       sources."caniuse-api-3.0.0"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."case-sensitive-paths-webpack-plugin-2.4.0"
       sources."caseless-0.12.0"
       sources."chalk-2.4.2"
@@ -99702,7 +99972,7 @@ in
       sources."ecc-jsbn-0.1.2"
       sources."ee-first-1.1.1"
       sources."ejs-2.7.4"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -101350,7 +101620,7 @@ in
     };
     dependencies = [
       sources."@eslint/eslintrc-1.3.2"
-      sources."@humanwhocodes/config-array-0.10.5"
+      sources."@humanwhocodes/config-array-0.10.6"
       sources."@humanwhocodes/gitignore-to-minimatch-1.0.2"
       sources."@humanwhocodes/module-importer-1.0.1"
       sources."@humanwhocodes/object-schema-1.2.1"
@@ -101487,7 +101757,7 @@ in
     };
     dependencies = [
       sources."@eslint/eslintrc-1.3.2"
-      sources."@humanwhocodes/config-array-0.10.5"
+      sources."@humanwhocodes/config-array-0.10.6"
       sources."@humanwhocodes/gitignore-to-minimatch-1.0.2"
       sources."@humanwhocodes/module-importer-1.0.1"
       sources."@humanwhocodes/object-schema-1.2.1"
@@ -102168,7 +102438,7 @@ in
       })
       sources."camelcase-6.3.0"
       sources."caniuse-api-3.0.0"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       (sources."chalk-4.1.2" // {
         dependencies = [
           sources."ansi-styles-4.3.0"
@@ -102422,7 +102692,7 @@ in
       sources."duplexer3-0.1.5"
       sources."duplexify-3.7.1"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -104056,7 +104326,7 @@ in
       sources."callsites-3.1.0"
       sources."camelcase-5.3.1"
       sources."camelcase-keys-6.2.2"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."chalk-2.4.2"
       sources."chownr-1.1.4"
       sources."ci-info-2.0.0"
@@ -104082,7 +104352,7 @@ in
       })
       sources."delay-5.0.0"
       sources."devtools-protocol-0.0.981744"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."emoji-regex-8.0.0"
       sources."encoding-0.1.13"
       sources."end-of-stream-1.4.4"
@@ -106723,7 +106993,7 @@ in
         ];
       })
       sources."camelcase-6.3.0"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       (sources."chalk-4.1.2" // {
         dependencies = [
           sources."ansi-styles-4.3.0"
@@ -106786,7 +107056,7 @@ in
       sources."domutils-2.8.0"
       sources."dot-prop-5.3.0"
       sources."duplexer3-0.1.5"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."emoji-regex-8.0.0"
       sources."encoding-0.1.13"
       sources."end-of-stream-1.4.4"
@@ -106921,7 +107191,7 @@ in
       sources."onetime-5.1.2"
       sources."open-7.4.2"
       sources."opentracing-0.14.7"
-      sources."ordered-binary-1.3.0"
+      sources."ordered-binary-1.4.0"
       sources."os-tmpdir-1.0.2"
       sources."p-cancelable-2.1.1"
       sources."p-finally-1.0.0"
@@ -109541,7 +109811,7 @@ in
       sources."cookie-signature-1.0.6"
       sources."cosmiconfig-7.0.1"
       sources."cosmiconfig-toml-loader-1.0.0"
-      sources."cosmiconfig-typescript-loader-4.1.0"
+      sources."cosmiconfig-typescript-loader-4.1.1"
       sources."create-require-1.1.1"
       (sources."cross-spawn-6.0.5" // {
         dependencies = [
@@ -115660,7 +115930,7 @@ in
       sources."bufferutil-4.0.6"
       sources."bytes-3.1.2"
       sources."call-bind-1.0.2"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."canvas-2.10.1"
       sources."chalk-2.4.2"
       sources."chardet-1.4.0"
@@ -115725,7 +115995,7 @@ in
       })
       sources."dotenv-8.6.0"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."emoji-regex-8.0.0"
       sources."encodeurl-1.0.2"
       sources."encoding-0.1.13"
@@ -116753,10 +117023,10 @@ in
   lerna = nodeEnv.buildNodePackage {
     name = "lerna";
     packageName = "lerna";
-    version = "5.5.2";
+    version = "5.5.4";
     src = fetchurl {
-      url = "https://registry.npmjs.org/lerna/-/lerna-5.5.2.tgz";
-      sha512 = "P0ThZMfWJ4BP9xRbXaLyoOCYjlPN615FRV2ZBnTBA12lw32IlcREIgvF0N1zZX7wXtsmN56rU3CABoJ5lU8xuw==";
+      url = "https://registry.npmjs.org/lerna/-/lerna-5.5.4.tgz";
+      sha512 = "LAFQ/U6SL7/EM0sedtFaFS4b0RbTqsYYOJ6LV9Y7l/zWFlqLcg41vLblkNRuxsNB5FZBNpfiWvXmd1KiWkQ/yQ==";
     };
     dependencies = [
       sources."@babel/code-frame-7.18.6"
@@ -116774,22 +117044,22 @@ in
       sources."@gar/promisify-1.1.3"
       sources."@hutson/parse-repository-url-3.0.2"
       sources."@isaacs/string-locale-compare-1.1.0"
-      sources."@lerna/add-5.5.2"
-      sources."@lerna/bootstrap-5.5.2"
-      sources."@lerna/changed-5.5.2"
-      sources."@lerna/check-working-tree-5.5.2"
-      sources."@lerna/child-process-5.5.2"
-      sources."@lerna/clean-5.5.2"
-      sources."@lerna/cli-5.5.2"
-      sources."@lerna/collect-uncommitted-5.5.2"
-      sources."@lerna/collect-updates-5.5.2"
-      sources."@lerna/command-5.5.2"
-      (sources."@lerna/conventional-commits-5.5.2" // {
+      sources."@lerna/add-5.5.4"
+      sources."@lerna/bootstrap-5.5.4"
+      sources."@lerna/changed-5.5.4"
+      sources."@lerna/check-working-tree-5.5.4"
+      sources."@lerna/child-process-5.5.4"
+      sources."@lerna/clean-5.5.4"
+      sources."@lerna/cli-5.5.4"
+      sources."@lerna/collect-uncommitted-5.5.4"
+      sources."@lerna/collect-updates-5.5.4"
+      sources."@lerna/command-5.5.4"
+      (sources."@lerna/conventional-commits-5.5.4" // {
         dependencies = [
           sources."pify-5.0.0"
         ];
       })
-      (sources."@lerna/create-5.5.2" // {
+      (sources."@lerna/create-5.5.4" // {
         dependencies = [
           sources."builtins-5.0.1"
           sources."pify-5.0.0"
@@ -116797,67 +117067,67 @@ in
           sources."yargs-parser-20.2.4"
         ];
       })
-      sources."@lerna/create-symlink-5.5.2"
-      sources."@lerna/describe-ref-5.5.2"
-      sources."@lerna/diff-5.5.2"
-      sources."@lerna/exec-5.5.2"
-      sources."@lerna/filter-options-5.5.2"
-      sources."@lerna/filter-packages-5.5.2"
-      sources."@lerna/get-npm-exec-opts-5.5.2"
-      sources."@lerna/get-packed-5.5.2"
-      sources."@lerna/github-client-5.5.2"
-      sources."@lerna/gitlab-client-5.5.2"
-      sources."@lerna/global-options-5.5.2"
-      sources."@lerna/has-npm-version-5.5.2"
-      sources."@lerna/import-5.5.2"
-      sources."@lerna/info-5.5.2"
-      sources."@lerna/init-5.5.2"
-      sources."@lerna/link-5.5.2"
-      sources."@lerna/list-5.5.2"
-      sources."@lerna/listable-5.5.2"
-      sources."@lerna/log-packed-5.5.2"
-      (sources."@lerna/npm-conf-5.5.2" // {
+      sources."@lerna/create-symlink-5.5.4"
+      sources."@lerna/describe-ref-5.5.4"
+      sources."@lerna/diff-5.5.4"
+      sources."@lerna/exec-5.5.4"
+      sources."@lerna/filter-options-5.5.4"
+      sources."@lerna/filter-packages-5.5.4"
+      sources."@lerna/get-npm-exec-opts-5.5.4"
+      sources."@lerna/get-packed-5.5.4"
+      sources."@lerna/github-client-5.5.4"
+      sources."@lerna/gitlab-client-5.5.4"
+      sources."@lerna/global-options-5.5.4"
+      sources."@lerna/has-npm-version-5.5.4"
+      sources."@lerna/import-5.5.4"
+      sources."@lerna/info-5.5.4"
+      sources."@lerna/init-5.5.4"
+      sources."@lerna/link-5.5.4"
+      sources."@lerna/list-5.5.4"
+      sources."@lerna/listable-5.5.4"
+      sources."@lerna/log-packed-5.5.4"
+      (sources."@lerna/npm-conf-5.5.4" // {
         dependencies = [
           sources."pify-5.0.0"
         ];
       })
-      sources."@lerna/npm-dist-tag-5.5.2"
-      sources."@lerna/npm-install-5.5.2"
-      (sources."@lerna/npm-publish-5.5.2" // {
+      sources."@lerna/npm-dist-tag-5.5.4"
+      sources."@lerna/npm-install-5.5.4"
+      (sources."@lerna/npm-publish-5.5.4" // {
         dependencies = [
           sources."pify-5.0.0"
         ];
       })
-      sources."@lerna/npm-run-script-5.5.2"
-      sources."@lerna/otplease-5.5.2"
-      sources."@lerna/output-5.5.2"
-      sources."@lerna/pack-directory-5.5.2"
-      sources."@lerna/package-5.5.2"
-      sources."@lerna/package-graph-5.5.2"
-      sources."@lerna/prerelease-id-from-version-5.5.2"
-      sources."@lerna/profiler-5.5.2"
-      sources."@lerna/project-5.5.2"
-      sources."@lerna/prompt-5.5.2"
-      sources."@lerna/publish-5.5.2"
-      sources."@lerna/pulse-till-done-5.5.2"
-      sources."@lerna/query-graph-5.5.2"
-      sources."@lerna/resolve-symlink-5.5.2"
-      sources."@lerna/rimraf-dir-5.5.2"
-      sources."@lerna/run-5.5.2"
-      sources."@lerna/run-lifecycle-5.5.2"
-      sources."@lerna/run-topologically-5.5.2"
-      sources."@lerna/symlink-binary-5.5.2"
-      sources."@lerna/symlink-dependencies-5.5.2"
-      (sources."@lerna/temp-write-5.5.2" // {
+      sources."@lerna/npm-run-script-5.5.4"
+      sources."@lerna/otplease-5.5.4"
+      sources."@lerna/output-5.5.4"
+      sources."@lerna/pack-directory-5.5.4"
+      sources."@lerna/package-5.5.4"
+      sources."@lerna/package-graph-5.5.4"
+      sources."@lerna/prerelease-id-from-version-5.5.4"
+      sources."@lerna/profiler-5.5.4"
+      sources."@lerna/project-5.5.4"
+      sources."@lerna/prompt-5.5.4"
+      sources."@lerna/publish-5.5.4"
+      sources."@lerna/pulse-till-done-5.5.4"
+      sources."@lerna/query-graph-5.5.4"
+      sources."@lerna/resolve-symlink-5.5.4"
+      sources."@lerna/rimraf-dir-5.5.4"
+      sources."@lerna/run-5.5.4"
+      sources."@lerna/run-lifecycle-5.5.4"
+      sources."@lerna/run-topologically-5.5.4"
+      sources."@lerna/symlink-binary-5.5.4"
+      sources."@lerna/symlink-dependencies-5.5.4"
+      (sources."@lerna/temp-write-5.5.4" // {
         dependencies = [
           sources."make-dir-3.1.0"
           sources."semver-6.3.0"
         ];
       })
-      sources."@lerna/timer-5.5.2"
-      sources."@lerna/validation-error-5.5.2"
-      sources."@lerna/version-5.5.2"
-      (sources."@lerna/write-log-file-5.5.2" // {
+      sources."@lerna/timer-5.5.4"
+      sources."@lerna/validation-error-5.5.4"
+      sources."@lerna/version-5.5.4"
+      (sources."@lerna/write-log-file-5.5.4" // {
         dependencies = [
           sources."write-file-atomic-4.0.2"
         ];
@@ -116870,7 +117140,7 @@ in
           sources."builtins-5.0.1"
           sources."hosted-git-info-5.1.0"
           sources."lru-cache-7.14.0"
-          sources."npm-package-arg-9.1.0"
+          sources."npm-package-arg-9.1.2"
           sources."validate-npm-package-name-4.0.0"
         ];
       })
@@ -116895,8 +117165,8 @@ in
       sources."@npmcli/package-json-2.0.0"
       sources."@npmcli/promise-spawn-3.0.0"
       sources."@npmcli/run-script-4.2.1"
-      sources."@nrwl/cli-14.7.17"
-      sources."@nrwl/tao-14.7.17"
+      sources."@nrwl/cli-14.8.1"
+      sources."@nrwl/tao-14.8.1"
       sources."@octokit/auth-token-3.0.1"
       sources."@octokit/core-4.0.5"
       (sources."@octokit/endpoint-7.0.2" // {
@@ -116948,7 +117218,7 @@ in
       sources."@types/normalize-package-data-2.4.1"
       sources."@types/parse-json-4.0.0"
       sources."@yarnpkg/lockfile-1.1.0"
-      (sources."@yarnpkg/parsers-3.0.0-rc.21" // {
+      (sources."@yarnpkg/parsers-3.0.0-rc.22" // {
         dependencies = [
           sources."argparse-1.0.10"
           sources."js-yaml-3.14.1"
@@ -117174,7 +117444,7 @@ in
           sources."builtins-5.0.1"
           sources."hosted-git-info-5.1.0"
           sources."lru-cache-7.14.0"
-          sources."npm-package-arg-9.1.0"
+          sources."npm-package-arg-9.1.2"
           sources."validate-npm-package-name-4.0.0"
         ];
       })
@@ -117221,7 +117491,7 @@ in
           sources."builtins-5.0.1"
           sources."hosted-git-info-5.1.0"
           sources."lru-cache-7.14.0"
-          sources."npm-package-arg-9.1.0"
+          sources."npm-package-arg-9.1.2"
           sources."validate-npm-package-name-4.0.0"
         ];
       })
@@ -117230,7 +117500,7 @@ in
           sources."builtins-5.0.1"
           sources."hosted-git-info-5.1.0"
           sources."lru-cache-7.14.0"
-          sources."npm-package-arg-9.1.0"
+          sources."npm-package-arg-9.1.2"
           sources."validate-npm-package-name-4.0.0"
         ];
       })
@@ -117335,7 +117605,7 @@ in
           sources."hosted-git-info-5.1.0"
           sources."lru-cache-7.14.0"
           sources."npm-normalize-package-bin-2.0.0"
-          sources."npm-package-arg-9.1.0"
+          sources."npm-package-arg-9.1.2"
           sources."validate-npm-package-name-4.0.0"
         ];
       })
@@ -117344,13 +117614,13 @@ in
           sources."builtins-5.0.1"
           sources."hosted-git-info-5.1.0"
           sources."lru-cache-7.14.0"
-          sources."npm-package-arg-9.1.0"
+          sources."npm-package-arg-9.1.2"
           sources."validate-npm-package-name-4.0.0"
         ];
       })
       sources."npm-run-path-4.0.1"
       sources."npmlog-6.0.2"
-      (sources."nx-14.7.17" // {
+      (sources."nx-14.8.1" // {
         dependencies = [
           sources."chalk-4.1.0"
           sources."cli-spinners-2.6.1"
@@ -117385,7 +117655,7 @@ in
           sources."builtins-5.0.1"
           sources."hosted-git-info-5.1.0"
           sources."lru-cache-7.14.0"
-          sources."npm-package-arg-9.1.0"
+          sources."npm-package-arg-9.1.2"
           sources."validate-npm-package-name-4.0.0"
         ];
       })
@@ -118703,7 +118973,7 @@ in
       sources."semver-5.7.1"
       sources."set-blocking-2.0.0"
       sources."showdown-1.9.1"
-      (sources."smartdc-auth-2.5.8" // {
+      (sources."smartdc-auth-2.5.9" // {
         dependencies = [
           sources."bunyan-1.8.12"
           sources."clone-0.1.5"
@@ -118712,16 +118982,9 @@ in
               sources."assert-plus-0.1.5"
             ];
           })
-          sources."extsprintf-1.0.0"
-          sources."json-schema-0.2.2"
-          (sources."jsprim-0.3.0" // {
-            dependencies = [
-              sources."verror-1.3.3"
-            ];
-          })
           sources."once-1.3.0"
-          sources."vasync-1.4.3"
-          sources."verror-1.1.0"
+          sources."vasync-2.2.1"
+          sources."verror-1.10.0"
         ];
       })
       sources."sshpk-1.17.0"
@@ -119202,7 +119465,7 @@ in
       })
       sources."cache-base-1.0.1"
       sources."call-bind-1.0.2"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."case-sensitive-paths-webpack-plugin-2.1.2"
       sources."chalk-2.4.2"
       sources."chart.js-2.9.4"
@@ -119289,7 +119552,7 @@ in
       sources."domain-browser-1.2.0"
       sources."duplexify-3.7.1"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -120757,11 +121020,11 @@ in
       sources."@jest/environment-27.5.1"
       sources."@jest/fake-timers-27.5.1"
       sources."@jest/types-27.5.1"
-      sources."@ledgerhq/devices-7.0.1"
-      sources."@ledgerhq/errors-6.10.2"
-      sources."@ledgerhq/hw-transport-6.27.4"
-      sources."@ledgerhq/hw-transport-node-hid-6.27.4"
-      sources."@ledgerhq/hw-transport-node-hid-noevents-6.27.4"
+      sources."@ledgerhq/devices-7.0.2"
+      sources."@ledgerhq/errors-6.11.0"
+      sources."@ledgerhq/hw-transport-6.27.5"
+      sources."@ledgerhq/hw-transport-node-hid-6.27.5"
+      sources."@ledgerhq/hw-transport-node-hid-noevents-6.27.5"
       (sources."@ledgerhq/hw-transport-u2f-5.36.0-deprecated" // {
         dependencies = [
           sources."@ledgerhq/devices-5.51.1"
@@ -122937,10 +123200,10 @@ in
   npm-check-updates = nodeEnv.buildNodePackage {
     name = "npm-check-updates";
     packageName = "npm-check-updates";
-    version = "16.3.2";
+    version = "16.3.3";
     src = fetchurl {
-      url = "https://registry.npmjs.org/npm-check-updates/-/npm-check-updates-16.3.2.tgz";
-      sha512 = "ebxWtGPu8yHmT+MYB/UvluemkpV81nFOZEMOtlw7/YygyyZq0eYFbkDy8/M5k3brbhtWjIrnBNXV4bPLoVWiOg==";
+      url = "https://registry.npmjs.org/npm-check-updates/-/npm-check-updates-16.3.3.tgz";
+      sha512 = "8qdciOLfDUDX8HbK0vnF2sDaOdoUAmpyYGWfWxGDmpMTiMY30lnz6Qvz0TDPd4qhjFS9S8Ca4VJ9rS+hysY9Og==";
     };
     dependencies = [
       sources."@gar/promisify-1.1.3"
@@ -123129,7 +123392,7 @@ in
       sources."npm-bundled-1.1.2"
       sources."npm-install-checks-5.0.0"
       sources."npm-normalize-package-bin-1.0.1"
-      sources."npm-package-arg-9.1.0"
+      sources."npm-package-arg-9.1.2"
       (sources."npm-packlist-5.1.3" // {
         dependencies = [
           sources."glob-8.0.3"
@@ -124166,7 +124429,7 @@ in
       sources."caller-path-2.0.0"
       sources."callsites-2.0.0"
       sources."caniuse-api-3.0.0"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."caseless-0.12.0"
       sources."chalk-2.4.2"
       sources."chokidar-2.1.8"
@@ -124299,7 +124562,7 @@ in
       sources."duplexer2-0.1.4"
       sources."ecc-jsbn-0.1.2"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -125078,7 +125341,7 @@ in
       sources."buffer-from-1.1.2"
       sources."callsites-3.1.0"
       sources."caniuse-api-3.0.0"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."caseless-0.12.0"
       (sources."chalk-4.1.2" // {
         dependencies = [
@@ -125127,7 +125390,7 @@ in
       sources."dotenv-7.0.0"
       sources."dotenv-expand-5.1.0"
       sources."ecc-jsbn-0.1.2"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."entities-3.0.1"
       sources."error-ex-1.3.2"
       sources."escalade-3.1.1"
@@ -125215,7 +125478,7 @@ in
       sources."oauth-sign-0.9.0"
       sources."once-1.4.0"
       sources."optionator-0.8.3"
-      sources."ordered-binary-1.3.0"
+      sources."ordered-binary-1.4.0"
       sources."parent-module-1.0.1"
       sources."parse-json-5.2.0"
       sources."parse5-5.1.0"
@@ -127270,7 +127533,7 @@ in
       sources."browserslist-4.21.4"
       sources."caching-transform-4.0.0"
       sources."camelcase-5.3.1"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."chalk-2.4.2"
       sources."clean-stack-2.2.0"
       sources."cliui-6.0.0"
@@ -127283,7 +127546,7 @@ in
       sources."debug-4.3.4"
       sources."decamelize-1.2.0"
       sources."default-require-extensions-3.0.0"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."emoji-regex-8.0.0"
       sources."es6-error-4.1.1"
       sources."escalade-3.1.1"
@@ -128622,7 +128885,7 @@ in
       sources."camel-case-3.0.0"
       sources."camelcase-5.3.1"
       sources."caniuse-api-3.0.0"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."case-sensitive-paths-webpack-plugin-2.4.0"
       sources."caw-2.0.1"
       sources."chalk-2.4.2"
@@ -128841,7 +129104,7 @@ in
       sources."duplexify-3.7.1"
       sources."ee-first-1.1.1"
       sources."ejs-2.7.4"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -130425,7 +130688,7 @@ in
       sources."call-me-maybe-1.0.1"
       sources."camelcase-6.3.0"
       sources."camelize-1.0.0"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       (sources."chalk-2.4.2" // {
         dependencies = [
           sources."has-flag-3.0.0"
@@ -130476,7 +130739,7 @@ in
       sources."dompurify-2.4.0"
       sources."dot-prop-5.3.0"
       sources."duplexer3-0.1.5"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       (sources."elliptic-6.5.4" // {
         dependencies = [
           sources."bn.js-4.12.0"
@@ -131328,7 +131591,7 @@ in
     dependencies = [
       sources."@eslint/eslintrc-1.3.2"
       sources."@hpcc-js/wasm-1.16.1"
-      sources."@humanwhocodes/config-array-0.10.5"
+      sources."@humanwhocodes/config-array-0.10.6"
       sources."@humanwhocodes/gitignore-to-minimatch-1.0.2"
       sources."@humanwhocodes/module-importer-1.0.1"
       sources."@humanwhocodes/object-schema-1.2.1"
@@ -132043,7 +132306,7 @@ in
       sources."@types/cacheable-request-6.0.2"
       sources."@types/http-cache-semantics-4.0.1"
       sources."@types/keyv-3.1.4"
-      sources."@types/lodash-4.14.185"
+      sources."@types/lodash-4.14.186"
       sources."@types/node-18.7.23"
       sources."@types/responselike-1.0.0"
       sources."adm-zip-0.5.9"
@@ -133194,10 +133457,10 @@ in
   snyk = nodeEnv.buildNodePackage {
     name = "snyk";
     packageName = "snyk";
-    version = "1.1013.0";
+    version = "1.1014.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/snyk/-/snyk-1.1013.0.tgz";
-      sha512 = "Vcf5dQpHJurQ9hLDqnZNbblQcF1MZ3R94c4ZluC1mebPy8TtGr+047wfC3E7mF+QJOmLUmpiVaZPJ1sh2zj/Hw==";
+      url = "https://registry.npmjs.org/snyk/-/snyk-1.1014.0.tgz";
+      sha512 = "yyeGbIbZTHuBhKjyBs7Kb8CehT/aOorpXB5BNr8y9utZwQ+1Mu3+MNyweRPY67/3qMTOUCHnUxLBrcE5rXCkpA==";
     };
     buildInputs = globalBuildInputs;
     meta = {
@@ -133251,6 +133514,679 @@ in
     bypassCache = true;
     reconstructLock = true;
   };
+  solidity-language-server = nodeEnv.buildNodePackage {
+    name = "solidity-language-server";
+    packageName = "solidity-language-server";
+    version = "0.0.3";
+    src = fetchurl {
+      url = "https://registry.npmjs.org/solidity-language-server/-/solidity-language-server-0.0.3.tgz";
+      sha512 = "Q9mSWTU5rSmAt6jZwMiBGQoeJKbQydY/LoSBpNcUFXK3YQacffHGxBLFyYyxzjp4UWTYtz3zQ8dxb0snws2jHg==";
+    };
+    dependencies = [
+      sources."@babel/code-frame-7.18.6"
+      sources."@babel/helper-validator-identifier-7.19.1"
+      sources."@babel/highlight-7.18.6"
+      sources."@solidity-parser/parser-0.13.2"
+      sources."acorn-6.4.2"
+      sources."acorn-jsx-5.3.2"
+      sources."ajv-6.12.6"
+      sources."ajv-keywords-3.5.2"
+      sources."ansi-escapes-3.2.0"
+      sources."ansi-regex-5.0.1"
+      sources."ansi-styles-3.2.1"
+      sources."antlr4-4.7.1"
+      sources."antlr4ts-0.5.0-dev"
+      sources."anymatch-1.3.2"
+      sources."argparse-1.0.10"
+      sources."arr-diff-2.0.0"
+      sources."arr-flatten-1.1.0"
+      sources."arr-union-3.1.0"
+      sources."array-unique-0.2.1"
+      sources."assertion-error-1.1.0"
+      sources."assign-symbols-1.0.0"
+      sources."ast-parents-0.0.1"
+      sources."astral-regex-1.0.0"
+      sources."async-each-1.0.3"
+      sources."atob-2.1.2"
+      sources."balanced-match-1.0.2"
+      (sources."base-0.11.2" // {
+        dependencies = [
+          sources."define-property-1.0.0"
+          sources."isobject-3.0.1"
+        ];
+      })
+      sources."binary-extensions-1.13.1"
+      sources."bindings-1.5.0"
+      sources."brace-expansion-1.1.11"
+      sources."braces-1.8.5"
+      sources."browser-stdout-1.3.0"
+      sources."buffer-from-1.1.2"
+      (sources."cache-base-1.0.1" // {
+        dependencies = [
+          sources."isobject-3.0.1"
+        ];
+      })
+      sources."caller-callsite-2.0.0"
+      sources."caller-path-2.0.0"
+      sources."callsites-2.0.0"
+      sources."camelcase-4.1.0"
+      sources."chai-4.3.6"
+      (sources."chalk-2.4.2" // {
+        dependencies = [
+          sources."escape-string-regexp-1.0.5"
+        ];
+      })
+      sources."chardet-0.7.0"
+      sources."check-error-1.0.2"
+      sources."chokidar-1.7.0"
+      (sources."class-utils-0.3.6" // {
+        dependencies = [
+          sources."define-property-0.2.5"
+          (sources."is-accessor-descriptor-0.1.6" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          (sources."is-data-descriptor-0.1.4" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          sources."is-descriptor-0.1.6"
+          sources."isobject-3.0.1"
+          sources."kind-of-5.1.0"
+        ];
+      })
+      sources."cli-cursor-2.1.0"
+      sources."cli-width-2.2.1"
+      (sources."cliui-4.1.0" // {
+        dependencies = [
+          sources."ansi-regex-3.0.1"
+          sources."is-fullwidth-code-point-2.0.0"
+          sources."string-width-2.1.1"
+          sources."strip-ansi-4.0.0"
+        ];
+      })
+      sources."co-4.6.0"
+      sources."code-point-at-1.1.0"
+      sources."collection-visit-1.0.0"
+      sources."color-convert-1.9.3"
+      sources."color-name-1.1.3"
+      sources."colors-1.4.0"
+      sources."command-exists-1.2.9"
+      sources."commander-8.3.0"
+      sources."commondir-1.0.1"
+      sources."component-emitter-1.3.0"
+      sources."concat-map-0.0.1"
+      sources."copy-descriptor-0.1.1"
+      sources."core-util-is-1.0.3"
+      sources."cosmiconfig-5.2.1"
+      sources."cross-spawn-6.0.5"
+      sources."debug-4.3.4"
+      sources."decamelize-1.2.0"
+      sources."decode-uri-component-0.2.0"
+      sources."deep-eql-3.0.1"
+      sources."deep-is-0.1.4"
+      (sources."define-property-2.0.2" // {
+        dependencies = [
+          sources."isobject-3.0.1"
+        ];
+      })
+      sources."diff-3.5.0"
+      sources."doctrine-3.0.0"
+      sources."emoji-regex-9.2.2"
+      sources."eol-0.9.1"
+      sources."error-ex-1.3.2"
+      sources."escape-string-regexp-4.0.0"
+      (sources."eslint-5.16.0" // {
+        dependencies = [
+          sources."ansi-regex-3.0.1"
+          sources."import-fresh-3.3.0"
+          sources."resolve-from-4.0.0"
+          sources."strip-ansi-4.0.0"
+        ];
+      })
+      sources."eslint-scope-4.0.3"
+      sources."eslint-utils-1.4.3"
+      sources."eslint-visitor-keys-1.3.0"
+      sources."espree-5.0.1"
+      sources."esprima-4.0.1"
+      (sources."esquery-1.4.0" // {
+        dependencies = [
+          sources."estraverse-5.3.0"
+        ];
+      })
+      (sources."esrecurse-4.3.0" // {
+        dependencies = [
+          sources."estraverse-5.3.0"
+        ];
+      })
+      sources."estraverse-4.3.0"
+      sources."esutils-2.0.3"
+      (sources."execa-0.7.0" // {
+        dependencies = [
+          sources."cross-spawn-5.1.0"
+          sources."lru-cache-4.1.5"
+          sources."yallist-2.1.2"
+        ];
+      })
+      sources."expand-brackets-0.1.5"
+      sources."expand-range-1.8.2"
+      (sources."extend-shallow-3.0.2" // {
+        dependencies = [
+          sources."is-extendable-1.0.1"
+        ];
+      })
+      sources."external-editor-3.1.0"
+      sources."extglob-0.3.2"
+      sources."fast-deep-equal-3.1.3"
+      sources."fast-diff-1.2.0"
+      sources."fast-json-stable-stringify-2.1.0"
+      sources."fast-levenshtein-2.0.6"
+      (sources."figures-2.0.0" // {
+        dependencies = [
+          sources."escape-string-regexp-1.0.5"
+        ];
+      })
+      sources."file-entry-cache-5.0.1"
+      sources."file-uri-to-path-1.0.0"
+      sources."filename-regex-2.0.1"
+      sources."fill-range-2.2.4"
+      sources."find-cache-dir-2.1.0"
+      sources."find-up-3.0.0"
+      sources."flat-cache-2.0.1"
+      sources."flatted-2.0.2"
+      sources."follow-redirects-1.15.2"
+      sources."for-in-1.0.2"
+      sources."for-own-0.1.5"
+      sources."fragment-cache-0.2.1"
+      sources."fs-extra-4.0.3"
+      sources."fs.realpath-1.0.0"
+      sources."fsevents-1.2.13"
+      sources."functional-red-black-tree-1.0.1"
+      sources."get-caller-file-1.0.3"
+      sources."get-func-name-2.0.0"
+      sources."get-stream-3.0.0"
+      sources."get-value-2.0.6"
+      sources."glob-7.2.3"
+      sources."glob-base-0.3.0"
+      sources."glob-parent-2.0.0"
+      sources."globals-11.12.0"
+      sources."graceful-fs-4.2.10"
+      sources."growl-1.10.3"
+      sources."has-flag-3.0.0"
+      (sources."has-value-1.0.0" // {
+        dependencies = [
+          sources."isobject-3.0.1"
+        ];
+      })
+      (sources."has-values-1.0.0" // {
+        dependencies = [
+          (sources."is-number-3.0.0" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          sources."kind-of-4.0.0"
+        ];
+      })
+      sources."he-1.1.1"
+      sources."iconv-lite-0.4.24"
+      sources."ignore-4.0.6"
+      sources."import-fresh-2.0.0"
+      sources."imurmurhash-0.1.4"
+      sources."inflight-1.0.6"
+      sources."inherits-2.0.4"
+      (sources."inquirer-6.5.2" // {
+        dependencies = [
+          sources."ansi-regex-3.0.1"
+          sources."is-fullwidth-code-point-2.0.0"
+          (sources."string-width-2.1.1" // {
+            dependencies = [
+              sources."strip-ansi-4.0.0"
+            ];
+          })
+          (sources."strip-ansi-5.2.0" // {
+            dependencies = [
+              sources."ansi-regex-4.1.1"
+            ];
+          })
+        ];
+      })
+      sources."invert-kv-1.0.0"
+      (sources."is-accessor-descriptor-1.0.0" // {
+        dependencies = [
+          sources."kind-of-6.0.3"
+        ];
+      })
+      sources."is-arrayish-0.2.1"
+      sources."is-binary-path-1.0.1"
+      sources."is-buffer-1.1.6"
+      (sources."is-data-descriptor-1.0.0" // {
+        dependencies = [
+          sources."kind-of-6.0.3"
+        ];
+      })
+      (sources."is-descriptor-1.0.2" // {
+        dependencies = [
+          sources."kind-of-6.0.3"
+        ];
+      })
+      sources."is-directory-0.3.1"
+      sources."is-dotfile-1.0.3"
+      sources."is-equal-shallow-0.1.3"
+      sources."is-extendable-0.1.1"
+      sources."is-extglob-1.0.0"
+      sources."is-fullwidth-code-point-3.0.0"
+      sources."is-glob-2.0.1"
+      sources."is-number-2.1.0"
+      (sources."is-plain-object-2.0.4" // {
+        dependencies = [
+          sources."isobject-3.0.1"
+        ];
+      })
+      sources."is-posix-bracket-0.1.1"
+      sources."is-primitive-2.0.0"
+      sources."is-stream-1.1.0"
+      sources."is-windows-1.0.2"
+      sources."isarray-1.0.0"
+      sources."isexe-2.0.0"
+      sources."isobject-2.1.0"
+      sources."js-sha3-0.8.0"
+      sources."js-string-escape-1.0.1"
+      sources."js-tokens-4.0.0"
+      sources."js-yaml-3.14.1"
+      sources."json-parse-better-errors-1.0.2"
+      sources."json-schema-traverse-0.4.1"
+      sources."json-stable-stringify-without-jsonify-1.0.1"
+      sources."jsonfile-4.0.0"
+      sources."kind-of-3.2.2"
+      sources."lcid-1.0.0"
+      sources."levn-0.3.0"
+      sources."locate-path-3.0.0"
+      sources."lodash-4.17.21"
+      sources."loupe-2.3.4"
+      sources."lru-cache-6.0.0"
+      sources."make-dir-2.1.0"
+      sources."map-cache-0.2.2"
+      sources."map-visit-1.0.0"
+      sources."math-random-1.0.4"
+      sources."mem-1.1.0"
+      sources."memorystream-0.3.1"
+      sources."micromatch-2.3.11"
+      sources."mimic-fn-1.2.0"
+      sources."minimatch-3.1.2"
+      sources."minimist-1.2.6"
+      (sources."mixin-deep-1.3.2" // {
+        dependencies = [
+          sources."is-extendable-1.0.1"
+        ];
+      })
+      sources."mkdirp-0.5.6"
+      (sources."mocha-4.1.0" // {
+        dependencies = [
+          sources."commander-2.11.0"
+          sources."debug-3.1.0"
+          sources."diff-3.3.1"
+          sources."escape-string-regexp-1.0.5"
+          sources."glob-7.1.2"
+          sources."has-flag-2.0.0"
+          sources."minimist-0.0.8"
+          sources."mkdirp-0.5.1"
+          sources."ms-2.0.0"
+          sources."supports-color-4.4.0"
+        ];
+      })
+      sources."ms-2.1.2"
+      sources."mute-stream-0.0.7"
+      sources."nan-2.16.0"
+      (sources."nanomatch-1.2.13" // {
+        dependencies = [
+          sources."arr-diff-4.0.0"
+          sources."array-unique-0.3.2"
+          sources."kind-of-6.0.3"
+        ];
+      })
+      sources."natural-compare-1.4.0"
+      (sources."nethereum-codegen-1.0.24" // {
+        dependencies = [
+          sources."fs-extra-5.0.0"
+        ];
+      })
+      sources."nice-try-1.0.5"
+      sources."normalize-path-2.1.1"
+      sources."npm-run-path-2.0.2"
+      sources."number-is-nan-1.0.1"
+      (sources."object-copy-0.1.0" // {
+        dependencies = [
+          sources."define-property-0.2.5"
+          sources."is-accessor-descriptor-0.1.6"
+          sources."is-data-descriptor-0.1.4"
+          (sources."is-descriptor-0.1.6" // {
+            dependencies = [
+              sources."kind-of-5.1.0"
+            ];
+          })
+        ];
+      })
+      (sources."object-visit-1.0.1" // {
+        dependencies = [
+          sources."isobject-3.0.1"
+        ];
+      })
+      sources."object.omit-2.0.1"
+      (sources."object.pick-1.3.0" // {
+        dependencies = [
+          sources."isobject-3.0.1"
+        ];
+      })
+      sources."once-1.4.0"
+      sources."onetime-2.0.1"
+      sources."optionator-0.8.3"
+      sources."os-locale-2.1.0"
+      sources."os-tmpdir-1.0.2"
+      sources."p-finally-1.0.0"
+      sources."p-limit-2.3.0"
+      sources."p-locate-3.0.0"
+      sources."p-try-2.2.0"
+      (sources."parent-module-1.0.1" // {
+        dependencies = [
+          sources."callsites-3.1.0"
+        ];
+      })
+      sources."parse-glob-3.0.4"
+      sources."parse-json-4.0.0"
+      sources."pascalcase-0.1.1"
+      sources."path-exists-3.0.0"
+      sources."path-is-absolute-1.0.1"
+      sources."path-is-inside-1.0.2"
+      sources."path-key-2.0.1"
+      sources."pathval-1.1.1"
+      sources."pegjs-0.10.0"
+      sources."pify-4.0.1"
+      sources."pkg-dir-3.0.0"
+      sources."posix-character-classes-0.1.1"
+      sources."prelude-ls-1.1.2"
+      sources."preserve-0.2.0"
+      sources."prettier-2.7.1"
+      (sources."prettier-plugin-solidity-1.0.0-beta.17" // {
+        dependencies = [
+          sources."semver-7.3.7"
+        ];
+      })
+      sources."process-nextick-args-2.0.1"
+      sources."progress-2.0.3"
+      sources."pseudomap-1.0.2"
+      sources."punycode-2.1.1"
+      (sources."randomatic-3.1.1" // {
+        dependencies = [
+          sources."is-number-4.0.0"
+          sources."kind-of-6.0.3"
+        ];
+      })
+      sources."readable-stream-2.3.7"
+      (sources."readdirp-2.2.1" // {
+        dependencies = [
+          sources."arr-diff-4.0.0"
+          sources."array-unique-0.3.2"
+          (sources."braces-2.3.2" // {
+            dependencies = [
+              sources."extend-shallow-2.0.1"
+            ];
+          })
+          sources."debug-2.6.9"
+          (sources."expand-brackets-2.1.4" // {
+            dependencies = [
+              sources."define-property-0.2.5"
+              sources."extend-shallow-2.0.1"
+            ];
+          })
+          (sources."extglob-2.0.4" // {
+            dependencies = [
+              sources."define-property-1.0.0"
+              sources."extend-shallow-2.0.1"
+            ];
+          })
+          (sources."fill-range-4.0.0" // {
+            dependencies = [
+              sources."extend-shallow-2.0.1"
+            ];
+          })
+          (sources."is-accessor-descriptor-0.1.6" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          (sources."is-data-descriptor-0.1.4" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          (sources."is-descriptor-0.1.6" // {
+            dependencies = [
+              sources."kind-of-5.1.0"
+            ];
+          })
+          (sources."is-number-3.0.0" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          sources."isobject-3.0.1"
+          sources."kind-of-6.0.3"
+          sources."micromatch-3.1.10"
+          sources."ms-2.0.0"
+        ];
+      })
+      sources."regex-cache-0.4.4"
+      sources."regex-not-1.0.2"
+      sources."regexpp-2.0.1"
+      sources."remove-trailing-separator-1.1.0"
+      sources."repeat-element-1.1.4"
+      sources."repeat-string-1.6.1"
+      sources."require-directory-2.1.1"
+      sources."require-from-string-2.0.2"
+      sources."require-main-filename-1.0.1"
+      sources."resolve-from-3.0.0"
+      sources."resolve-url-0.2.1"
+      sources."restore-cursor-2.0.0"
+      sources."ret-0.1.15"
+      sources."rimraf-2.6.3"
+      sources."run-async-2.4.1"
+      sources."rxjs-6.6.7"
+      sources."safe-buffer-5.1.2"
+      sources."safe-regex-1.1.0"
+      sources."safer-buffer-2.1.2"
+      sources."semver-5.7.1"
+      sources."set-blocking-2.0.0"
+      (sources."set-value-2.0.1" // {
+        dependencies = [
+          sources."extend-shallow-2.0.1"
+        ];
+      })
+      sources."shebang-command-1.2.0"
+      sources."shebang-regex-1.0.0"
+      sources."signal-exit-3.0.7"
+      (sources."slice-ansi-2.1.0" // {
+        dependencies = [
+          sources."is-fullwidth-code-point-2.0.0"
+        ];
+      })
+      (sources."snapdragon-0.8.2" // {
+        dependencies = [
+          sources."debug-2.6.9"
+          sources."define-property-0.2.5"
+          sources."extend-shallow-2.0.1"
+          (sources."is-accessor-descriptor-0.1.6" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          (sources."is-data-descriptor-0.1.4" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          sources."is-descriptor-0.1.6"
+          sources."kind-of-5.1.0"
+          sources."ms-2.0.0"
+          sources."source-map-0.5.7"
+        ];
+      })
+      (sources."snapdragon-node-2.1.1" // {
+        dependencies = [
+          sources."define-property-1.0.0"
+          sources."isobject-3.0.1"
+        ];
+      })
+      sources."snapdragon-util-3.0.1"
+      sources."sol-digger-0.0.2"
+      sources."sol-explore-1.6.1"
+      sources."solc-0.8.17"
+      (sources."solhint-3.3.7" // {
+        dependencies = [
+          sources."@solidity-parser/parser-0.14.3"
+          sources."commander-2.18.0"
+          sources."prettier-1.19.1"
+          sources."semver-6.3.0"
+        ];
+      })
+      sources."solidity-comments-extractor-0.0.7"
+      (sources."solium-1.2.5" // {
+        dependencies = [
+          sources."ajv-5.5.2"
+          sources."commander-2.20.3"
+          sources."fast-deep-equal-1.1.0"
+          sources."json-schema-traverse-0.3.1"
+        ];
+      })
+      sources."solium-plugin-security-0.1.1"
+      sources."solparse-2.2.8"
+      sources."solparse-exp-jb-2.2.23"
+      sources."source-map-0.6.1"
+      sources."source-map-resolve-0.5.3"
+      sources."source-map-support-0.5.21"
+      sources."source-map-url-0.4.1"
+      sources."split-string-3.1.0"
+      sources."sprintf-js-1.0.3"
+      (sources."static-extend-0.1.2" // {
+        dependencies = [
+          sources."define-property-0.2.5"
+          (sources."is-accessor-descriptor-0.1.6" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          (sources."is-data-descriptor-0.1.4" // {
+            dependencies = [
+              sources."kind-of-3.2.2"
+            ];
+          })
+          sources."is-descriptor-0.1.6"
+          sources."kind-of-5.1.0"
+        ];
+      })
+      (sources."string-width-4.2.3" // {
+        dependencies = [
+          sources."emoji-regex-8.0.0"
+        ];
+      })
+      sources."string_decoder-1.1.1"
+      sources."strip-ansi-6.0.1"
+      sources."strip-eof-1.0.0"
+      sources."strip-json-comments-2.0.1"
+      sources."supports-color-5.5.0"
+      (sources."table-5.4.6" // {
+        dependencies = [
+          sources."ansi-regex-4.1.1"
+          sources."emoji-regex-7.0.3"
+          sources."is-fullwidth-code-point-2.0.0"
+          sources."string-width-3.1.0"
+          sources."strip-ansi-5.2.0"
+        ];
+      })
+      sources."text-table-0.2.0"
+      sources."through-2.3.8"
+      sources."tmp-0.0.33"
+      sources."to-object-path-0.3.0"
+      sources."to-regex-3.0.2"
+      (sources."to-regex-range-2.1.1" // {
+        dependencies = [
+          sources."is-number-3.0.0"
+        ];
+      })
+      sources."tslib-1.14.1"
+      sources."type-check-0.3.2"
+      sources."type-detect-4.0.8"
+      sources."union-value-1.0.1"
+      sources."universalify-0.1.2"
+      (sources."unset-value-1.0.0" // {
+        dependencies = [
+          (sources."has-value-0.3.1" // {
+            dependencies = [
+              sources."isobject-2.1.0"
+            ];
+          })
+          sources."has-values-0.1.4"
+          sources."isobject-3.0.1"
+        ];
+      })
+      sources."uri-js-4.4.1"
+      sources."urix-0.1.0"
+      sources."use-3.1.1"
+      sources."util-deprecate-1.0.2"
+      sources."vscode-jsonrpc-6.0.0"
+      (sources."vscode-languageclient-7.0.0" // {
+        dependencies = [
+          sources."semver-7.3.7"
+        ];
+      })
+      sources."vscode-languageserver-7.0.0"
+      sources."vscode-languageserver-protocol-3.16.0"
+      sources."vscode-languageserver-textdocument-1.0.7"
+      sources."vscode-languageserver-types-3.16.0"
+      sources."vscode-uri-3.0.2"
+      sources."which-1.3.1"
+      sources."which-module-2.0.0"
+      sources."word-wrap-1.2.3"
+      (sources."wrap-ansi-2.1.0" // {
+        dependencies = [
+          sources."ansi-regex-2.1.1"
+          sources."is-fullwidth-code-point-1.0.0"
+          sources."string-width-1.0.2"
+          sources."strip-ansi-3.0.1"
+        ];
+      })
+      sources."wrappy-1.0.2"
+      sources."write-1.0.3"
+      sources."y18n-3.2.2"
+      sources."yallist-4.0.0"
+      sources."yaml-js-0.2.3"
+      (sources."yargs-10.1.2" // {
+        dependencies = [
+          sources."ansi-regex-3.0.1"
+          sources."find-up-2.1.0"
+          sources."is-fullwidth-code-point-2.0.0"
+          sources."locate-path-2.0.0"
+          sources."p-limit-1.3.0"
+          sources."p-locate-2.0.0"
+          sources."p-try-1.0.0"
+          sources."string-width-2.1.1"
+          sources."strip-ansi-4.0.0"
+        ];
+      })
+      sources."yargs-parser-8.1.0"
+    ];
+    buildInputs = globalBuildInputs;
+    meta = {
+      description = "Ethereum Solidity Language for Visual Studio Code";
+      homepage = "https://github.com/juanfranblanco/vscode-solidity#readme";
+      license = "MIT";
+    };
+    production = true;
+    bypassCache = true;
+    reconstructLock = true;
+  };
   speed-test = nodeEnv.buildNodePackage {
     name = "speed-test";
     packageName = "speed-test";
@@ -135764,7 +136700,7 @@ in
       sources."buffer-crc32-0.2.13"
       sources."call-bind-1.0.2"
       sources."callsites-3.1.0"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."chalk-2.4.2"
       sources."character-parser-2.2.0"
       sources."chokidar-3.5.3"
@@ -135782,7 +136718,7 @@ in
       sources."detect-indent-6.1.0"
       sources."diff-4.0.2"
       sources."doctypes-1.1.0"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."errno-0.1.8"
       sources."es6-promise-3.3.1"
       sources."escalade-3.1.1"
@@ -136053,7 +136989,7 @@ in
       sources."browserslist-4.21.4"
       sources."buffer-crc32-0.2.13"
       sources."call-bind-1.0.2"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."chalk-2.4.2"
       sources."character-parser-2.2.0"
       sources."chokidar-3.5.3"
@@ -136072,7 +137008,7 @@ in
       sources."detect-indent-6.1.0"
       sources."diff-4.0.2"
       sources."doctypes-1.1.0"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."emmet-2.3.6"
       sources."errno-0.1.8"
       sources."es6-promise-3.3.1"
@@ -138718,7 +139654,7 @@ in
           sources."ms-2.1.2"
         ];
       })
-      (sources."@humanwhocodes/config-array-0.10.5" // {
+      (sources."@humanwhocodes/config-array-0.10.6" // {
         dependencies = [
           sources."debug-4.3.4"
           sources."ms-2.1.2"
@@ -141818,10 +142754,10 @@ in
   three = nodeEnv.buildNodePackage {
     name = "three";
     packageName = "three";
-    version = "0.144.0";
+    version = "0.145.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/three/-/three-0.144.0.tgz";
-      sha512 = "R8AXPuqfjfRJKkYoTQcTK7A6i3AdO9++2n8ubya/GTU+fEHhYKu1ZooRSCPkx69jbnzT7dD/xEo6eROQTt2lJw==";
+      url = "https://registry.npmjs.org/three/-/three-0.145.0.tgz";
+      sha512 = "EKoHQEtEJ4CB6b2BGMBgLZrfwLjXcSUfoI/MiIXUuRpeYsfK5aPWbYhdtIVWOH+x6X0TouldHKHBuc/LAiFzAw==";
     };
     buildInputs = globalBuildInputs;
     meta = {
@@ -142376,10 +143312,10 @@ in
   typescript-language-server = nodeEnv.buildNodePackage {
     name = "typescript-language-server";
     packageName = "typescript-language-server";
-    version = "1.2.0";
+    version = "2.0.0";
     src = fetchurl {
-      url = "https://registry.npmjs.org/typescript-language-server/-/typescript-language-server-1.2.0.tgz";
-      sha512 = "Ahxko4dKgOY/pGTMdzeVw/NTIZC4z33OqEs7xlR3VEV36IZX12OfJ8uwXSbmTJlCh1QQ12dpQgwUuNvSfbWB4w==";
+      url = "https://registry.npmjs.org/typescript-language-server/-/typescript-language-server-2.0.0.tgz";
+      sha512 = "wBV3iSt2498Wl6wMozCRDyPrL0KsFtthvYqVZ3JFRyreBGlxEe3bfK2bnLSwtRwYAZuO9n1roi/NNn94rT5Y+w==";
     };
     dependencies = [
       sources."commander-9.4.0"
@@ -143377,10 +144313,10 @@ in
   vercel = nodeEnv.buildNodePackage {
     name = "vercel";
     packageName = "vercel";
-    version = "28.4.4";
+    version = "28.4.5";
     src = fetchurl {
-      url = "https://registry.npmjs.org/vercel/-/vercel-28.4.4.tgz";
-      sha512 = "BMdBkziDVmH2dybFYon0+8DQ3jgbLKcDFJ+psyfX6hnxccFSHyepEUmPSbQYVMiB0Guv1WgqMVlwJCNMhoIRvw==";
+      url = "https://registry.npmjs.org/vercel/-/vercel-28.4.5.tgz";
+      sha512 = "TUXBOpXSK9nfdpgb9VzdRAz7EwmhMBJf8mTtIB5iEA17oqgK9KkdT7W/0Vgv9bmHOv2ADgeTfOkuE2SYxlp/xA==";
     };
     dependencies = [
       sources."@edge-runtime/format-1.1.0-beta.33"
@@ -143399,24 +144335,24 @@ in
       sources."@ts-morph/common-0.11.1"
       sources."@types/json-schema-7.0.11"
       sources."@types/node-18.7.23"
-      sources."@vercel/build-utils-5.5.2"
-      sources."@vercel/go-2.2.10"
-      sources."@vercel/hydrogen-0.0.23"
-      sources."@vercel/next-3.2.0"
+      sources."@vercel/build-utils-5.5.3"
+      sources."@vercel/go-2.2.11"
+      sources."@vercel/hydrogen-0.0.24"
+      sources."@vercel/next-3.2.1"
       sources."@vercel/nft-0.22.1"
-      sources."@vercel/node-2.5.20"
+      sources."@vercel/node-2.5.21"
       sources."@vercel/node-bridge-3.0.0"
-      sources."@vercel/python-3.1.19"
-      sources."@vercel/redwood-1.0.28"
-      sources."@vercel/remix-1.0.29"
+      sources."@vercel/python-3.1.20"
+      sources."@vercel/redwood-1.0.29"
+      sources."@vercel/remix-1.0.30"
       (sources."@vercel/routing-utils-2.0.2" // {
         dependencies = [
           sources."ajv-6.12.6"
           sources."json-schema-traverse-0.4.1"
         ];
       })
-      sources."@vercel/ruby-1.3.36"
-      sources."@vercel/static-build-1.0.28"
+      sources."@vercel/ruby-1.3.37"
+      sources."@vercel/static-build-1.0.29"
       sources."@vercel/static-config-2.0.3"
       sources."abbrev-1.1.1"
       sources."acorn-8.8.0"
@@ -145552,7 +146488,7 @@ in
           sources."strip-json-comments-3.1.1"
         ];
       })
-      sources."@humanwhocodes/config-array-0.10.5"
+      sources."@humanwhocodes/config-array-0.10.6"
       sources."@humanwhocodes/gitignore-to-minimatch-1.0.2"
       sources."@humanwhocodes/object-schema-1.2.1"
       sources."@mdn/browser-compat-data-5.1.8"
@@ -146389,10 +147325,10 @@ in
       sources."ajv-keywords-3.5.2"
       sources."browserslist-4.21.4"
       sources."buffer-from-1.1.2"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."chrome-trace-event-1.0.3"
       sources."commander-2.20.3"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."enhanced-resolve-5.10.0"
       sources."es-module-lexer-0.9.3"
       sources."escalade-3.1.1"
@@ -146493,13 +147429,13 @@ in
       sources."ajv-keywords-3.5.2"
       sources."browserslist-4.21.4"
       sources."buffer-from-1.1.2"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."chrome-trace-event-1.0.3"
       sources."clone-deep-4.0.1"
       sources."colorette-2.0.19"
       sources."commander-7.2.0"
       sources."cross-spawn-7.0.3"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."enhanced-resolve-5.10.0"
       sources."envinfo-7.8.1"
       sources."es-module-lexer-0.9.3"
@@ -146667,7 +147603,7 @@ in
       sources."bufferutil-4.0.6"
       sources."bytes-3.0.0"
       sources."call-bind-1.0.2"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."chokidar-3.5.3"
       sources."chrome-trace-event-1.0.3"
       sources."colorette-2.0.19"
@@ -146695,7 +147631,7 @@ in
       sources."dns-equal-1.0.0"
       sources."dns-packet-5.4.0"
       sources."ee-first-1.1.1"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."encodeurl-1.0.2"
       sources."enhanced-resolve-5.10.0"
       sources."es-module-lexer-0.9.3"
@@ -146969,11 +147905,11 @@ in
       sources."braces-3.0.2"
       sources."browserslist-4.21.4"
       sources."buffer-from-1.1.2"
-      sources."caniuse-lite-1.0.30001412"
+      sources."caniuse-lite-1.0.30001414"
       sources."chrome-trace-event-1.0.3"
       sources."commander-2.20.3"
       sources."dir-glob-3.0.1"
-      sources."electron-to-chromium-1.4.266"
+      sources."electron-to-chromium-1.4.268"
       sources."enhanced-resolve-5.10.0"
       sources."es-module-lexer-0.9.3"
       sources."escalade-3.1.1"
@@ -147534,10 +148470,10 @@ in
   wrangler = nodeEnv.buildNodePackage {
     name = "wrangler";
     packageName = "wrangler";
-    version = "2.1.8";
+    version = "2.1.9";
     src = fetchurl {
-      url = "https://registry.npmjs.org/wrangler/-/wrangler-2.1.8.tgz";
-      sha512 = "9QJ/X+xz5uLFUPaE4ENuJY8smt88b05kXSuauXB4DhfF79ndY4tjlgiS2+EVjPv1hB/xkB1KFBSoUMTrMDH3qw==";
+      url = "https://registry.npmjs.org/wrangler/-/wrangler-2.1.9.tgz";
+      sha512 = "ryrkpUEqgJZIiGgo+VCUYtl0B+shEbyp3FZzT5+GYnyfpLtQutAZlS/s5iOC0qjZ7TcRzWS1PSb9fE9nDSvCKg==";
     };
     dependencies = [
       sources."@cloudflare/kv-asset-handler-0.2.0"
@@ -147729,7 +148665,7 @@ in
           sources."ms-2.1.2"
         ];
       })
-      (sources."@humanwhocodes/config-array-0.10.5" // {
+      (sources."@humanwhocodes/config-array-0.10.6" // {
         dependencies = [
           sources."debug-4.3.4"
           sources."ms-2.1.2"
