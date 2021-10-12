From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] init: python3Packages.slugid 2.0.0
Date: Tue, 12 Oct 2021 20:34:13 +0000
Message-ID: <141409.patch.184142919979@nixpkgs.nixlore.dev>
In-Reply-To: <141409@nixpkgs.nixlore.dev>
References: <141409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141409/commits/1841429199795fb7fe66c7410bdfb39c0c54ba99
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slugid/default.nix         | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/slugid/default.nix

diff --git a/pkgs/development/python-modules/slugid/default.nix b/pkgs/development/python-modules/slugid/default.nix
new file mode 100644
index 000000000000..70106eafc247
--- /dev/null
+++ b/pkgs/development/python-modules/slugid/default.nix
@@ -0,0 +1,26 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, python3
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "slugid";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "taskcluster";
+    repo = "slugid.py";
+    rev = "v${version}";
+    sha256 = "McBxGRi8KqVhe2Xez5k4G67R5wBCCoh41dRsTKW4xMA=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [ tox twine ];
+
+  meta = with lib; {
+    description = "Compress UUIDs. a URL-safe base64 UUID encoder for generating 22 character slugs";
+    homepage = "https://github.com/taskcluster/slugid.py";
+    license = licenses.mpl20;
+    #maintainers = [];
+  };
+} 
