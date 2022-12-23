From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fakedns: init at unstable
Date: Fri, 23 Dec 2022 13:03:17 +0000
Message-ID: <207413.patch.6c2d4c7f5107@nixpkgs.nixlore.dev>
In-Reply-To: <207413@nixpkgs.nixlore.dev>
References: <207413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207413/commits/6c2d4c7f5107fb5bacb79302cdb23a918d3f13cd
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/fakedns/default.nix | 27 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/networking/fakedns/default.nix

diff --git a/pkgs/tools/networking/fakedns/default.nix b/pkgs/tools/networking/fakedns/default.nix
new file mode 100644
index 000000000000..13129e9d5366
--- /dev/null
+++ b/pkgs/tools/networking/fakedns/default.nix
@@ -0,0 +1,27 @@
+{ python3, fetchFromGitHub, lib }:
+
+python3.pkgs.buildPythonApplication {
+  pname = "fakedns";
+  version = "2022-08-14";
+
+  src = fetchFromGitHub {
+    owner = "wahlflo";
+    repo = "fakedns";
+    rev = "11397c3e5180f30de184fba1dbfe9fc8ea85fadd";
+    sha256 = "sha256-ZGNZ8pa9loSTDqrx3ra7sRfsDKzJ1Z2UDlsg+qGq9xo=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    cli-formatter
+    dns-messages
+  ];
+
+  pythonImportsCheck = [ "fakedns" ];
+
+  meta = {
+    description = "A fake DNS server for malware analysis";
+    homepage = "https://github.com/wahlflo/fakedns";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.symphorien ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7e418de29c3..f0d0dd9300f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4444,6 +4444,8 @@ with pkgs;
 
   facter = callPackage ../tools/system/facter { };
 
+  fakedns = callPackage ../tools/networking/fakedns { };
+
   faketty = callPackage ../tools/misc/faketty { };
 
   fasd = callPackage ../tools/misc/fasd { };
