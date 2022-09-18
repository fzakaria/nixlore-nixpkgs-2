From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldapnomnom: init at unstable-2022-09-18
Date: Sun, 18 Sep 2022 15:08:15 +0000
Message-ID: <191806.patch.b6d0414b2295@nixpkgs.nixlore.dev>
In-Reply-To: <191806@nixpkgs.nixlore.dev>
References: <191806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191806/commits/b6d0414b229541c79597b0abdfb302412897f3d9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ldapnomnom/default.nix | 25 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/security/ldapnomnom/default.nix

diff --git a/pkgs/tools/security/ldapnomnom/default.nix b/pkgs/tools/security/ldapnomnom/default.nix
new file mode 100644
index 000000000000..15146232b1bd
--- /dev/null
+++ b/pkgs/tools/security/ldapnomnom/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "ldapnomnom";
+  version = "unstable-2022-09-18";
+
+  src = fetchFromGitHub {
+    owner = "lkarlslund";
+    repo = pname;
+    rev = "c6560a58c74b663f46a5fed7b63986cf96f1e366";
+    hash = "sha256-tyPmCIO5ByO7pppe6dNtu+V8gtasQbzMkf5WrVG8S/I=";
+  };
+
+  vendorSha256 = "sha256-psITrOXWh+3XXLSdo862ln8n7AkO00KB4mHyTdbDCkY=";
+
+  meta = with lib; {
+    description = "Tool to anonymously bruteforce usernames from Domain controllers";
+    homepage = "https://github.com/lkarlslund/ldapnomnom";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5ce4aadbdbc..c87e95b414e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8515,6 +8515,8 @@ with pkgs;
 
   ldapmonitor = callPackage ../tools/security/ldapmonitor { };
 
+  ldapnomnom = callPackage ../tools/security/ldapnomnom { };
+
   ldapvi = callPackage ../tools/misc/ldapvi { };
 
   ldeep = python3Packages.callPackage ../tools/security/ldeep { };
