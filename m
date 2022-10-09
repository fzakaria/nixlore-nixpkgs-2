From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] spf-engine: apply review comments
Date: Sun, 09 Oct 2022 08:54:18 +0000
Message-ID: <195197.patch.3d8ffea12c29@nixpkgs.nixlore.dev>
In-Reply-To: <195197@nixpkgs.nixlore.dev>
References: <195197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195197/commits/3d8ffea12c2932cc355971a68c7bdaf15f6d7e7a
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymilter/default.nix            |  2 ++
 pkgs/servers/mail/spf-engine/default.nix           | 14 +++++++++-----
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pymilter/default.nix b/pkgs/development/python-modules/pymilter/default.nix
index 46ca3d27c3aa..0724161bf423 100644
--- a/pkgs/development/python-modules/pymilter/default.nix
+++ b/pkgs/development/python-modules/pymilter/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
     rm testpolicy.py
   '';
 
+  pythonImportsCheck = [ "Milter" ];
+
   meta = with lib; {
     homepage = "http://bmsi.com/python/milter.html";
     description = "Python bindings for libmilter api";
diff --git a/pkgs/servers/mail/spf-engine/default.nix b/pkgs/servers/mail/spf-engine/default.nix
index 9237d735971a..0f2e98582514 100644
--- a/pkgs/servers/mail/spf-engine/default.nix
+++ b/pkgs/servers/mail/spf-engine/default.nix
@@ -2,25 +2,29 @@
 
 buildPythonApplication rec {
   pname = "spf-engine";
-  majorVersion = lib.versions.majorMinor version;
   version = "2.9.3";
 
   src = fetchurl {
-    url = "https://launchpad.net/${pname}/${majorVersion}/${version}/+download/${pname}-${version}.tar.gz";
+    url = "https://launchpad.net/${pname}/${lib.versions.majorMinor version}/${version}/+download/${pname}-${version}.tar.gz";
     sha256 = "sha256-w0Nb+L/Os3KPApENoylxCVaCD4FvgmvpfVvwCkt2IDE=";
   };
 
   propagatedBuildInputs = [ pyspf dnspython authres pymilter ];
 
-  preBuild = ''
+  pythonImportsCheck = [
+    "spf_engine"
+    "spf_engine.milter_spf"
+    "spf_engine.policyd_spf"
+  ];
+
+  postPatch = ''
     substituteInPlace setup.py --replace "'/etc'" "'$out/etc'"
   '';
 
   meta = with lib; {
-    homepage = "https://launchpad.net/${pname}/";
+    homepage = "https://launchpad.net/spf-engine/";
     description = "Postfix policy engine for Sender Policy Framework (SPF) checking";
     maintainers = with maintainers; [ abbradar ];
     license = licenses.asl20;
-    platforms = platforms.all;
   };
 }
