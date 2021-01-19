From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-synapse-ldap3, matrix-synapse-pam: Add metadata
Date: Tue, 19 Jan 2021 19:10:21 +0000
Message-ID: <110004.patch.4962313af7d7@nixpkgs.nixlore.dev>
In-Reply-To: <110004@nixpkgs.nixlore.dev>
References: <110004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110004/commits/4962313af7d796eca0f401d2528ccf3a51503516
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-synapse/plugins/ldap3.nix | 7 +++++++
 pkgs/servers/matrix-synapse/plugins/pam.nix   | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/servers/matrix-synapse/plugins/ldap3.nix b/pkgs/servers/matrix-synapse/plugins/ldap3.nix
index 9f1aec20033b..7dfd35609314 100644
--- a/pkgs/servers/matrix-synapse/plugins/ldap3.nix
+++ b/pkgs/servers/matrix-synapse/plugins/ldap3.nix
@@ -14,4 +14,11 @@ buildPythonPackage rec {
   # ldaptor is not ready for py3 yet
   doCheck = !isPy3k;
   checkInputs = [ ldaptor mock ];
+
+  meta = with lib; {
+    homepage = "https://github.com/matrix-org/matrix-synapse-ldap3";
+    description = "Allows synapse to use LDAP as a password provider";
+    maintainers = teams.matrix.members;
+    license = licenses.asl20;
+  };
 }
diff --git a/pkgs/servers/matrix-synapse/plugins/pam.nix b/pkgs/servers/matrix-synapse/plugins/pam.nix
index 47ee28a7794c..52e393f8f314 100644
--- a/pkgs/servers/matrix-synapse/plugins/pam.nix
+++ b/pkgs/servers/matrix-synapse/plugins/pam.nix
@@ -12,4 +12,11 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ twisted python-pam ];
+
+  meta = with lib; {
+    homepage = "https://github.com/14mRh4X0r/matrix-synapse-pam";
+    description = "Allows Synapse to use UNIX accounts through PAM";
+    maintainers = teams.matrix.members;
+    license = licenses.eupl11;
+  };
 }
