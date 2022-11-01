From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ical2orgpy: init at 0.4
Date: Tue, 01 Nov 2022 19:51:58 +0000
Message-ID: <199034.patch.6f3b6c2ceeff@nixpkgs.nixlore.dev>
In-Reply-To: <199034@nixpkgs.nixlore.dev>
References: <199034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199034/commits/6f3b6c2ceeff5ff01df1cbad2cb673db641c0fa0
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ical2orgpy/default.nix | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 15 ++++++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/applications/misc/ical2orgpy/default.nix

diff --git a/pkgs/applications/misc/ical2orgpy/default.nix b/pkgs/applications/misc/ical2orgpy/default.nix
new file mode 100644
index 000000000000..6151e760ce3c
--- /dev/null
+++ b/pkgs/applications/misc/ical2orgpy/default.nix
@@ -0,0 +1,51 @@
+{ lib
+, buildPythonApplication
+, fetchFromGitHub
+, pytestCheckHook
+, pbr
+, git
+, click
+, future
+, icalendar
+, pytz
+, tzlocal
+, recurring-ical-events
+, freezegun
+, pyyaml
+}:
+
+buildPythonApplication rec {
+  pname = "ical2orgpy";
+  version = "0.4";
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  src = fetchFromGitHub {
+    owner = "ical2org-py";
+    repo = "ical2org.py";
+    rev = "${version}";
+    sha256 = "1swvxrnicbs42lbaw415s2wj41bn30lkf4gvhhln5iq7mccygw2a";
+    leaveDotGit = true;
+  };
+
+  nativeBuildInputs = [
+    pbr
+    git
+  ];
+
+  propagatedBuildInputs = [
+    click
+    future
+    icalendar
+    pytz
+    tzlocal
+    recurring-ical-events
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    freezegun
+    pyyaml
+  ];
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 843fb9626744..3f5c667e9f65 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23608,6 +23608,21 @@ with pkgs;
     buildGoModule = buildGo117Module;
   };
 
+  ical2orgpy = callPackage ../applications/misc/ical2orgpy {
+    inherit (python3Packages)
+    buildPythonApplication
+    pytestCheckHook
+    pbr
+    click
+    future
+    icalendar
+    pytz
+    tzlocal
+    recurring-ical-events
+    freezegun
+    pyyaml;
+  };
+
   ic-keysmith = callPackage ../tools/security/ic-keysmith { };
 
   icecream = callPackage ../servers/icecream { };
