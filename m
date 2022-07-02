From: "Azat Bahawi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_logo: init at 6.0
Date: Sat, 02 Jul 2022 14:05:12 +0000
Message-ID: <179908.patch.95e8f32206c8@nixpkgs.nixlore.dev>
In-Reply-To: <179908@nixpkgs.nixlore.dev>
References: <179908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179908/commits/95e8f32206c801ee9ac57e2e61848d3178168bee
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/linux-logo/default.nix | 34 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/misc/linux-logo/default.nix

diff --git a/pkgs/tools/misc/linux-logo/default.nix b/pkgs/tools/misc/linux-logo/default.nix
new file mode 100644
index 000000000000..a37f25c17d0a
--- /dev/null
+++ b/pkgs/tools/misc/linux-logo/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gettext
+, which
+, nix-update-script
+}:
+
+stdenv.mkDerivation rec {
+  pname = "linux_logo";
+  version = "6.0";
+
+  src = fetchFromGitHub {
+    owner = "deater";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-q8QznEgnALJS//l7XXHZlq07pI2jCCm2USEU96rO8N0=";
+  };
+
+  nativeBuildInputs = [ gettext which ];
+
+  passthru.updateScript = nix-update-script {
+    attrPath = pname;
+  };
+
+  meta = with lib; {
+    description = "Prints an ASCII logo and some system info";
+    homepage = "http://www.deater.net/weave/vmwprod/linux_logo";
+    changelog = "https://github.com/deater/linux_logo/blob/${version}/CHANGES_IN_${version}";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ azahi ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 432f56dd83c8..b5ee92194274 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23932,6 +23932,8 @@ with pkgs;
 
   quicktemplate = callPackage ../development/tools/quicktemplate { };
 
+  linux_logo = callPackage ../tools/misc/linux-logo { };
+
   linux-pam = callPackage ../os-specific/linux/pam { };
 
   nss_ldap = callPackage ../os-specific/linux/nss_ldap { };
