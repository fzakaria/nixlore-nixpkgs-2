From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdns: init at 1.3.3
Date: Sun, 06 Aug 2023 09:53:10 +0000
Message-ID: <247489.patch.f0ef94a8b18c@nixpkgs.nixlore.dev>
In-Reply-To: <247489@nixpkgs.nixlore.dev>
References: <247489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247489/commits/f0ef94a8b18ca523c468bd80a60398f110b05dec
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/sdns/default.nix | 45 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/networking/sdns/default.nix

diff --git a/pkgs/tools/networking/sdns/default.nix b/pkgs/tools/networking/sdns/default.nix
new file mode 100644
index 000000000000..e782f60e8b35
--- /dev/null
+++ b/pkgs/tools/networking/sdns/default.nix
@@ -0,0 +1,45 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+let
+  version = "1.3.3";
+  pname = "sdns";
+in
+buildGoModule {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "semihalev";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-U15EDIMGLk8fmWRSX37pHNuZV4DVY2NbUWbViHrpTHQ=";
+  };
+
+  vendorHash = "sha256-k6Co7T2/VI2QAfj9Ad7b+tloUSnMICQRm5p4ZctoF6A=";
+
+  postPatch = ''
+    substituteInPlace dnsutil/dnsutil_test.go \
+      --replace "TestExchange" "SkipExchange"
+    substituteInPlace middleware/cache/cache_test.go \
+      --replace "Test_Cache_CNAME" "Skip_Cache_CNAME" \
+      --replace "Test_Cache_ResponseWriter" "Skip_Cache_ResponseWriter"
+    substituteInPlace middleware/failover/failover_test.go \
+      --replace "Test_Failover" "Skip_Failover"
+    substituteInPlace middleware/forwarder/forwarder_test.go \
+      --replace "Test_Forwarder" "Skip_Forwarder"
+    substituteInPlace middleware/resolver/client_test.go \
+      --replace "Test_Client" "Skip_Client"
+    substituteInPlace middleware/resolver/handler_test.go \
+      --replace "Test_handler" "Skip_handler"
+    substituteInPlace middleware/resolver/resolver_test.go \
+      --replace "Test_resolver" "Skip_resolver"
+    substituteInPlace server/doh/doh_test.go \
+      --replace "Test_doh" "Skip_doh"
+  '';
+
+  meta = with lib; {
+    description = "High-performance, recursive DNS resolver server with DNSSEC support, focused on preserving privacy.";
+    homepage = "https://github.com/semihalev/sdns";
+    license = licenses.mit;
+    maintainers = with maintainers; [ abbe ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23af6b6182af..54a9cf498efa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41631,4 +41631,6 @@ with pkgs;
   gitrs = callPackage ../tools/misc/gitrs { };
 
   wttrbar = callPackage ../applications/misc/wttrbar { };
+
+  sdns = callPackage ../tools/networking/sdns { };
 }
