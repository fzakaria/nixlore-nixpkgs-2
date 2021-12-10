From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lairucrem: init at 5.4.0
Date: Fri, 10 Dec 2021 16:33:34 +0000
Message-ID: <150089.patch.4eab52a1c071@nixpkgs.nixlore.dev>
In-Reply-To: <150089@nixpkgs.nixlore.dev>
References: <150089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150089/commits/4eab52a1c07172642bcab98687b85a5d7700c890
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/lairucrem/default.nix  | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/version-management/lairucrem/default.nix

diff --git a/pkgs/applications/version-management/lairucrem/default.nix b/pkgs/applications/version-management/lairucrem/default.nix
new file mode 100644
index 000000000000..b1ce085c5e7b
--- /dev/null
+++ b/pkgs/applications/version-management/lairucrem/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildPythonApplication, fetchFromSourcehut
+, pytest, mock, sh, mercurial
+, urwid, setuptools }:
+
+buildPythonApplication rec {
+  pname = "lairucrem";
+  version = "5.4.0";
+
+  src = fetchFromSourcehut {
+    vc = "hg";
+    owner = "~alainl";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-QW7rKpnXBWmlEEzMJnW19vdhTn5UmC4hDZvIL64kLIQ=";
+  };
+
+  propagatedBuildInputs = [ urwid setuptools ];
+  checkInputs = [ pytest mock sh mercurial ];
+  checkPhase = "py.test --doctest-modules -q";
+
+  meta = with lib; {
+    description = "A simple and powerful text-based interactive user interface for Mercurial";
+    homepage = "https://hg.sr.ht/~alainl/lairucrem";
+    license = licenses.wtfpl;
+    maintainers = with maintainers; [ pacien ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6d79f5cc134..03a24f3faa48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25589,6 +25589,8 @@ with pkgs;
 
   jmusicbot = callPackage ../applications/audio/jmusicbot { };
 
+  lairucrem = python3Packages.callPackage ../applications/version-management/lairucrem { };
+
   libquvi = callPackage ../applications/video/quvi/library.nix { };
 
   librespot = callPackage ../applications/audio/librespot {
