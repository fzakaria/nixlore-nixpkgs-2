From: "Parthiv Seetharaman" <pachum99@myrdd.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] seafdav: init at unstable-2021-05-09
Date: Sat, 25 Dec 2021 08:12:51 +0000
Message-ID: <152069.patch.929f49904548@nixpkgs.nixlore.dev>
In-Reply-To: <152069@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069/commits/929f49904548467dee4cf775dd24c3d9b04300c0
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/seafdav/default.nix | 40 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/servers/seafdav/default.nix

diff --git a/pkgs/servers/seafdav/default.nix b/pkgs/servers/seafdav/default.nix
new file mode 100644
index 000000000000..393dad7d5537
--- /dev/null
+++ b/pkgs/servers/seafdav/default.nix
@@ -0,0 +1,40 @@
+{ lib, fetchFromGitHub, python3 }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "seafdav";
+  version = "unstable-2021-05-09";
+
+  src = fetchFromGitHub {
+    owner = "haiwen";
+    repo = "seafdav";
+    rev = "0f178088879a8d03c22d9a6b55e7e7ddc39a0c0c"; # using a fixed revision because upstream may re-tag releases :/
+    sha256 = "1gpvmfamjbw90gh9njgmba58qnzxji1w1sra46spnhi9k778mds3";
+  };
+
+  doCheck = false; # disabled because it requires a ccnet environment
+
+
+  propagatedBuildInputs = with python3.pkgs; [
+    seaserv
+    seafobj
+    defusedxml
+    pysearpc
+    future
+    gunicorn
+    jinja2
+    json5
+    python-pam
+    pyyaml
+    six
+    lxml
+    sqlalchemy
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/haiwen/seafdav";
+    description = "WebDAV server for seafile";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ pacman99 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8434166c2935..c97323e77e3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33709,6 +33709,8 @@ with pkgs;
 
   seafile-shared = callPackage ../misc/seafile-shared { };
 
+  seafdav = callPackage ../servers/seafdav { };
+
   ser2net = callPackage ../servers/ser2net {};
 
   serviio = callPackage ../servers/serviio {};
