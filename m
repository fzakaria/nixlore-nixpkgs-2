From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.certbot-dns-inwx: init at 2.1.3
Date: Sat, 10 Sep 2022 13:11:44 +0000
Message-ID: <190677.patch.4a14bde4e4a7@nixpkgs.nixlore.dev>
In-Reply-To: <190677@nixpkgs.nixlore.dev>
References: <190677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190677/commits/4a14bde4e4a7e4c04afd397d811a009c60df1603
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../certbot-dns-inwx/default.nix              | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/certbot-dns-inwx/default.nix

diff --git a/pkgs/development/python-modules/certbot-dns-inwx/default.nix b/pkgs/development/python-modules/certbot-dns-inwx/default.nix
new file mode 100644
index 000000000000..7c24a042c95c
--- /dev/null
+++ b/pkgs/development/python-modules/certbot-dns-inwx/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, acme
+, certbot
+}:
+
+buildPythonPackage rec {
+  pname = "certbot-dns-inwx";
+  version = "2.1.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-yAgualY4J92pJ8PIkICg8w0eYHmT5L3qAUOCW/cAitw=";
+  };
+
+  propagatedBuildInputs = [
+    acme
+    certbot
+  ];
+
+  # Doesn't have any tests
+  doCheck = false;
+
+  pytestCheckHook = [ "certbot_dns_inwx" ];
+
+  meta = with lib; {
+    description = "INWX DNS Authenticator plugin for Certbot";
+    homepage = "https://github.com/oGGy990/certbot-dns-inwx";
+    license = with licenses; [ asl20 mit ];
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7b64d3225645..3a4a757d85cf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1691,6 +1691,8 @@ in {
 
   certbot-dns-cloudflare = callPackage ../development/python-modules/certbot-dns-cloudflare { };
 
+  certbot-dns-inwx = callPackage ../development/python-modules/certbot-dns-inwx { };
+
   certbot-dns-rfc2136 = callPackage ../development/python-modules/certbot-dns-rfc2136 { };
 
   certbot-dns-google = callPackage ../development/python-modules/certbot-dns-google { };
