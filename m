From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] added initial grakn derivation
Date: Sun, 14 Mar 2021 17:54:48 +0000
Message-ID: <116334.patch.40fb8c0840cb@nixpkgs.nixlore.dev>
In-Reply-To: <116334@nixpkgs.nixlore.dev>
References: <116334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116334/commits/40fb8c0840cb614879e236704404bfcbcdc563e6
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/grakn/grakn.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/servers/grakn/grakn.nix

diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
new file mode 100644
index 000000000000..706a2d983f17
--- /dev/null
+++ b/pkgs/servers/grakn/grakn.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, openjdk, fetchTarball }:
+
+stdenv.mkDerivation rec {
+    pname = "grakn";
+    version = "1.8.4";
+
+    linux_src = fetchTarball {
+        url = "https://github.com/graknlabs/grakn/releases/download/2.0.0-alpha-9/grakn-core-all-linux-2.0.0-alpha-9.tar.gz";
+        sha3 = "813dce8b2e3eccc81430dfd7f6825597af46450f";
+    };
+
+    buildDepends = [ openjdk ];
+
+    doCheck = true;
+
+    meta = with lib; {
+        description = "Grakn Core: The Knowledge Graph";
+        longDescription = ''
+            Grakn is a distributed knowledge graph: 
+            a logical database to organise large and 
+            complex networks of data as one body of knowledge.
+        '';
+        homepage = "https://www.grakn.ai/";
+        #changelog = "https://git.savannah.gnu.org/cgit/hello.git/plain/NEWS?h=v${version}";
+        license = licenses.gpl3Plus;
+        #maintainers = [ maintainers.eelco ];
+        platforms = platforms.all;
+    };
+}
