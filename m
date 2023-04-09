From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/34] drush-launcher: init at 0.10.2
Date: Sun, 09 Apr 2023 09:56:09 +0000
Message-ID: <225401.patch.f252bac1497f@nixpkgs.nixlore.dev>
In-Reply-To: <225401@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401/commits/f252bac1497f698598244869f922575ccbbe8ba0
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/drush-launcher/default.nix     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/development/tools/misc/drush-launcher/default.nix

diff --git a/pkgs/development/tools/misc/drush-launcher/default.nix b/pkgs/development/tools/misc/drush-launcher/default.nix
new file mode 100644
index 000000000000..3646b8127186
--- /dev/null
+++ b/pkgs/development/tools/misc/drush-launcher/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchFromGitHub, php }:
+
+php.buildComposerProject (finalAttrs: {
+  pname = "drush-launcher";
+  version = "0.10.2";
+
+  src = fetchFromGitHub {
+    owner = "drush-ops";
+    repo = "drush-launcher";
+    rev = finalAttrs.version;
+    sha256 = "sha256-bJaKDu5iNSI+QOCY2cZEVSsV0lSOkLB1eQ9Y9CRU7Pc=";
+  };
+
+  vendorHash = "sha256-wplVho3pbxOrUwWzmnt0atZcIzU9BpHAqbr6mjCb/3A=";
+
+  meta = with lib; {
+    description = "Command-line shell and Unix scripting interface for Drupal";
+    homepage = "https://github.com/drush-ops/drush";
+    license = licenses.gpl2;
+    maintainers = teams.php.members;
+  };
+})
