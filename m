From: "Tristan Helmich (omniIT)" <tristan.helmich@omniit.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] parsedmarc: init at 6.10.0
Date: Fri, 10 Jul 2020 08:46:10 +0000
Message-ID: <92836.patch.c5acbab761cc@nixpkgs.nixlore.dev>
In-Reply-To: <92836@nixpkgs.nixlore.dev>
References: <92836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92836/commits/c5acbab761cc0c01d63d548a9eb1150a6fc3abb4
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/parsedmarc/default.nix | 35 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/misc/parsedmarc/default.nix

diff --git a/pkgs/tools/misc/parsedmarc/default.nix b/pkgs/tools/misc/parsedmarc/default.nix
new file mode 100644
index 000000000000..9993e3dd4020
--- /dev/null
+++ b/pkgs/tools/misc/parsedmarc/default.nix
@@ -0,0 +1,35 @@
+{ lib, buildPythonApplication, fetchPypi, mail-parser, expiringdict, xmltodict
+, lxml, mailsuite, dateparser, geoip2, publicsuffix2, elasticsearch-dsl
+, kafka-python, tqdm }:
+
+buildPythonApplication rec {
+  pname = "parsedmarc";
+  version = "6.10.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "150drmxxn5m1flb7hqyf9rwrssw28bp2kak0ap8rmpjs8cy47lyl";
+  };
+
+  propagatedBuildInputs = [
+    mail-parser
+    expiringdict
+    xmltodict
+    lxml
+    mailsuite
+    dateparser
+    geoip2
+    publicsuffix2
+    elasticsearch-dsl
+    kafka-python
+    tqdm
+  ];
+
+  meta = {
+    description =
+      "A Python package and CLI for parsing aggregate and forensic DMARC reports";
+    homepage = "https://domainaware.github.io/parsedmarc/";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ fadenb ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 796e00581a10..e94ac5f48394 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11057,6 +11057,8 @@ in
 
   parinfer-rust = callPackage ../development/tools/parinfer-rust {};
 
+  parsedmarc = python3Packages.callPackage ../tools/misc/parsedmarc { };
+
   parse-cli-bin = callPackage ../development/tools/parse-cli-bin { };
 
   patchelf = callPackage ../development/tools/misc/patchelf { };
