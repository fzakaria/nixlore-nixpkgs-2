From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-synapse-rest-password-provider: init at unstable-2020-08-02
Date: Tue, 19 Jan 2021 19:10:20 +0000
Message-ID: <110004.patch.26ee936c19a9@nixpkgs.nixlore.dev>
In-Reply-To: <110004@nixpkgs.nixlore.dev>
References: <110004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110004/commits/26ee936c19a90ef3d5cf36b74e711d694b639c81
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../matrix-synapse/plugins/default.nix        |  1 +
 .../plugins/rest-password-provider.nix        | 20 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/servers/matrix-synapse/plugins/rest-password-provider.nix

diff --git a/pkgs/servers/matrix-synapse/plugins/default.nix b/pkgs/servers/matrix-synapse/plugins/default.nix
index f3dbaa1573f0..15557567e383 100644
--- a/pkgs/servers/matrix-synapse/plugins/default.nix
+++ b/pkgs/servers/matrix-synapse/plugins/default.nix
@@ -3,4 +3,5 @@
 {
   matrix-synapse-ldap3 = callPackage ./ldap3.nix { };
   matrix-synapse-pam = callPackage ./pam.nix { };
+  matrix-synapse-rest-password-provider = callPackage ./rest-password-provider.nix { };
 }
diff --git a/pkgs/servers/matrix-synapse/plugins/rest-password-provider.nix b/pkgs/servers/matrix-synapse/plugins/rest-password-provider.nix
new file mode 100644
index 000000000000..1099f9cf33cc
--- /dev/null
+++ b/pkgs/servers/matrix-synapse/plugins/rest-password-provider.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchFromGitHub }:
+
+buildPythonPackage rec {
+  pname = "matrix-synapse-rest-password-provider";
+  version = "unstable-2020-08-02";
+
+  src = fetchFromGitHub {
+    owner = "ma1uta";
+    repo = pname;
+    rev = "c782c84aeab1872e73b6c29aadb99d3852e26bbd";
+    sha256 = "0v9900d6919yq05s08ihrc8jclpaixfm8mwi60vhxalmddgwlhjy";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/ma1uta/matrix-synapse-rest-password-provider";
+    description = "Synapse password provider which allows you to validate a password for a given username and return a user profile using an existing backend";
+    maintainers = teams.matrix.members;
+    license = licenses.agpl3Only;
+  };
+}
