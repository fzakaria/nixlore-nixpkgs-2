From: "michaelBelsanti" <quasigod-io@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3.pkgs.gevent-emitter: init at 2.1
Date: Mon, 15 May 2023 17:01:06 +0000
Message-ID: <232065.patch.324b7516bf54@nixpkgs.nixlore.dev>
In-Reply-To: <232065@nixpkgs.nixlore.dev>
References: <232065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232065/commits/324b7516bf546a84b8216c4d5890b7f1feb83bbb
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gevent-eventemitter/default.nix           | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/gevent-eventemitter/default.nix

diff --git a/pkgs/development/python-modules/gevent-eventemitter/default.nix b/pkgs/development/python-modules/gevent-eventemitter/default.nix
new file mode 100644
index 000000000000..6e57c4fc894a
--- /dev/null
+++ b/pkgs/development/python-modules/gevent-eventemitter/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, gevent
+}:
+
+buildPythonPackage rec {
+  pname = "gevent-eventemitter";
+  version = "2.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "rossengeorgiev";
+    repo = "gevent-eventemitter";
+    rev = "v${version}";
+    hash = "sha256-aW4OsQi3N5yAMdbTd8rxbb2qYMfFJBR4WQFIXvxpiMw=";
+  };
+
+  pythonImportsCheck = [ "eventemitter" ];
+
+  propagatedBuildInputs = [ gevent ];
+
+  meta = with lib; {
+    description = "EventEmitter using gevent";
+    homepage = "https://github.com/rossengeorgiev/gevent-eventemitter";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ce1944ea8d88..771e8cf60c57 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4333,6 +4333,8 @@ self: super: with self; {
 
   gevent = callPackage ../development/python-modules/gevent { };
 
+  gevent-eventemitter = callPackage ../development/python-modules/gevent-eventemitter { };
+
   geventhttpclient = callPackage ../development/python-modules/geventhttpclient { };
 
   gevent-socketio = callPackage ../development/python-modules/gevent-socketio { };
