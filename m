From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3.pkgs.ihatemoney: 4.1 -> 4.1.4
Date: Fri, 21 Aug 2020 18:04:55 +0000
Message-ID: <95916.patch.3cf6501aaaff@nixpkgs.nixlore.dev>
In-Reply-To: <95916@nixpkgs.nixlore.dev>
References: <95916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95916/commits/3cf6501aaaff2926de82f5fea3b3bec8d2af8780
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/ihatemoney/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
index 5df5e6b18cd2..102ab10421cb 100644
--- a/pkgs/development/python-modules/ihatemoney/default.nix
+++ b/pkgs/development/python-modules/ihatemoney/default.nix
@@ -33,15 +33,22 @@
 
 buildPythonPackage rec {
   pname = "ihatemoney";
-  version = "4.1";
+  version = "4.1.4";
 
   src = fetchFromGitHub {
     owner = "spiral-project";
     repo = pname;
     rev = version;
-    sha256 = "1ai7v2i2rvswzv21nwyq51fvp8lr2x2cl3n34p11br06kc1pcmin";
+    sha256 = "1k9pgjvhvmr9wh15zrsxi14cg1fvj41lz2pq9lm03crlxv0frbcm";
   };
 
+  postPatch = ''
+    # remove patch release level pinning
+    sed -i 's/==\([0-9]*\.[0-9]*\).*"/~=\1"/' setup.py
+    # https://github.com/spiral-project/ihatemoney/issues/567
+    sed -i 's/WTForms~=2.2/WTForms>=2.1,<2.3/' setup.py
+  '';
+
   propagatedBuildInputs = [
     alembic
     aniso8601
