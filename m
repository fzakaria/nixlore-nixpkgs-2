From: "Soner Sayakci" <s.sayakci@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/tests/opensearch: init
Date: Fri, 27 May 2022 20:07:07 +0000
Message-ID: <175000.patch.4561785dfc6f@nixpkgs.nixlore.dev>
In-Reply-To: <175000@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000/commits/4561785dfc6f454ce4df116a212f9282be76a164
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                  |  1 +
 nixos/tests/opensearch.nix                 | 19 +++++++++++++++++++
 pkgs/servers/search/opensearch/default.nix |  3 +++
 3 files changed, 23 insertions(+)
 create mode 100644 nixos/tests/opensearch.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ced2687ed9a4..4e8334622f83 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -490,6 +490,7 @@ in {
   ombi = handleTest ./ombi.nix {};
   openarena = handleTest ./openarena.nix {};
   openldap = handleTest ./openldap.nix {};
+  opensearch = handleTest ./opensearch.nix {};
   openresty-lua = handleTest ./openresty-lua.nix {};
   opensmtpd = handleTest ./opensmtpd.nix {};
   opensmtpd-rspamd = handleTest ./opensmtpd-rspamd.nix {};
diff --git a/nixos/tests/opensearch.nix b/nixos/tests/opensearch.nix
new file mode 100644
index 000000000000..db63c2e053f5
--- /dev/null
+++ b/nixos/tests/opensearch.nix
@@ -0,0 +1,19 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "opensearch";
+  meta.maintainers = with pkgs.lib.maintainers; [ shyim ];
+
+  nodes.machine = {
+    virtualisation.memorySize = 2048;
+    services.opensearch.enable = true;
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("opensearch.service")
+    machine.wait_for_open_port(9200)
+
+    machine.succeed(
+        "curl --fail localhost:9200"
+    )
+  '';
+})
diff --git a/pkgs/servers/search/opensearch/default.nix b/pkgs/servers/search/opensearch/default.nix
index da1e739b4a2a..cf03d1939d9f 100644
--- a/pkgs/servers/search/opensearch/default.nix
+++ b/pkgs/servers/search/opensearch/default.nix
@@ -8,6 +8,7 @@
 , coreutils
 , autoPatchelfHook
 , zlib
+, nixosTests
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -41,6 +42,8 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.tests = { inherit (nixosTests) opensearch; };
+
   meta = {
     description = "Open Source, Distributed, RESTful Search Engine";
     homepage = "https://github.com/opensearch-project/OpenSearch";
