From: "Andrew Brooks" <andrew.brooks@flightaware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.email-validator: 1.3.1 -> 2.0.0
Date: Fri, 02 Jun 2023 21:46:07 +0000
Message-ID: <235657.patch.c431512b7894@nixpkgs.nixlore.dev>
In-Reply-To: <235657@nixpkgs.nixlore.dev>
References: <235657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235657/commits/c431512b78945386eab64090a47f72668c3e46cb
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/email-validator/default.nix  | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/email-validator/default.nix b/pkgs/development/python-modules/email-validator/default.nix
index 76b5b6fbe34a..63d9d54af9db 100644
--- a/pkgs/development/python-modules/email-validator/default.nix
+++ b/pkgs/development/python-modules/email-validator/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "email-validator";
-  version = "1.3.1";
+  version = "2.0.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "JoshData";
     repo = "python-${pname}";
     rev = "refs/tags/v${version}";
-    hash = "sha256-JW6Yrotm3HjUOUtNFxRorkrJKjzuwIXwjpUuMWEyLV0=";
+    hash = "sha256-o7UREa+IBiFjmqx0p+4XJCcoHQ/R6r2RtoezEcWvgbg=";
   };
 
   propagatedBuildInputs = [
@@ -30,16 +30,25 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  # importing some test modules and running some tests fails with
+  # dns.resolver.NoResolverConfiguration due to network sandboxing
+  preCheck =
+    let skipDNSResolver = testfile: "sed -i -E 's/^RESOLVER = .+//g' tests/test_${testfile}.py";
+    in ''
+    ${skipDNSResolver "deliverability"}
+    ${skipDNSResolver "main"}
+    '';
+
   disabledTests = [
-    # fails with dns.resolver.NoResolverConfiguration due to network sandboxing
+    "test_caching_dns_resolver"
     "test_deliverability_no_records"
     "test_deliverability_found"
     "test_deliverability_fails"
     "test_deliverability_dns_timeout"
     "test_email_example_reserved_domain"
     "test_main_single_good_input"
+    "test_main_single_bad_input"
     "test_main_multi_input"
-    "test_main_input_shim"
     "test_validate_email__with_caching_resolver"
     "test_validate_email__with_configured_resolver"
   ];
