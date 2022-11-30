From: "GuillaumeGen" <guillaume.genestier@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add mkdocs-same-dir
Date: Wed, 30 Nov 2022 14:29:18 +0000
Message-ID: <203757.patch.b0c0d3d6d3cb@nixpkgs.nixlore.dev>
In-Reply-To: <203757@nixpkgs.nixlore.dev>
References: <203757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203757/commits/b0c0d3d6d3cb3ca91f1800555120c08aa3a2047e
X-GitHub-Login: GuillaumeGen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2211.section.xml |  8 ++++
 .../manual/release-notes/rl-2211.section.md   |  2 +
 .../mkdocs-same-dir/default.nix               | 43 +++++++++++++++++++
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/mkdocs-same-dir/default.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
index 6a4573f6711f..dd460d093f47 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
@@ -1707,6 +1707,14 @@ services.github-runner.serviceOverrides.SupplementaryGroups = [
           <link linkend="opt-services.merecat.enable">services.merecat</link>
         </para>
       </listitem>
+      <listitem>
+        <para>
+          <link xlink:href="https://oprypin.github.io/mkdocs-same-dir">mkdocs-same-dir</link>,
+          a Python plugin for mkdocs to allow placing
+          <literal>mkdocs.yml</literal> in the same directory as
+          documentation.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <link xlink:href="https://netbird.io">netbird</link>, a zero
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index aedc3c7831c1..31d811601e70 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -499,6 +499,8 @@ In addition to numerous new and upgraded packages, this release includes the fol
 
 - [merecat](https://troglobit.com/projects/merecat/), a small and easy HTTP server based on thttpd. Available as [services.merecat](#opt-services.merecat.enable)
 
+- [mkdocs-same-dir](https://oprypin.github.io/mkdocs-same-dir), a Python plugin for mkdocs to allow placing `mkdocs.yml` in the same directory as documentation.
+
 - [netbird](https://netbird.io), a zero configuration VPN. Available as [services.netbird](options.html#opt-services.netbird.enable).
 
 - [ntfy.sh](https://ntfy.sh), a push notification service. Available as [services.ntfy-sh](#opt-services.ntfy-sh.enable)
diff --git a/pkgs/development/python-modules/mkdocs-same-dir/default.nix b/pkgs/development/python-modules/mkdocs-same-dir/default.nix
new file mode 100644
index 000000000000..1a4f43138529
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-same-dir/default.nix
@@ -0,0 +1,43 @@
+{ lib
+, callPackage
+, buildPythonPackage
+, fetchFromGitHub
+, mkdocs
+, poetry
+, pythonOlder
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-same-dir";
+  version = "v0.1.2";
+
+  disabled = pythonOlder "3.7";
+
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "oprypin";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-U83FAjytrmc3ezIrpGQSesflP6o7/d8FZcqDlCDxmiw=";
+  };
+
+  propagatedBuildInputs = [
+    mkdocs
+    poetry
+  ];
+
+  # No tests for python
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "mkdocs"
+  ];
+
+  meta = with lib; {
+    description = "Material for mkdocs-same-dir";
+    homepage = "https://oprypin.github.io/mkdocs-same-dir/";
+    license = licenses.mit;
+    maintainers = [];
+  };
+}
