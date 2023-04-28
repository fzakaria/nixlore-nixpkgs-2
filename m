From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spf-engine: 2.9.3 -> 3.0.4
Date: Fri, 28 Apr 2023 23:47:23 +0000
Message-ID: <228819.patch.7301fd9af576@nixpkgs.nixlore.dev>
In-Reply-To: <228819@nixpkgs.nixlore.dev>
References: <228819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228819/commits/7301fd9af576a48b28edd6f55f0c86321d0e8874
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/spf-engine/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/mail/spf-engine/default.nix b/pkgs/servers/mail/spf-engine/default.nix
index 0f2e98582514..c90522edf041 100644
--- a/pkgs/servers/mail/spf-engine/default.nix
+++ b/pkgs/servers/mail/spf-engine/default.nix
@@ -2,11 +2,12 @@
 
 buildPythonApplication rec {
   pname = "spf-engine";
-  version = "2.9.3";
+  version = "3.0.4";
+  format = "flit";
 
   src = fetchurl {
     url = "https://launchpad.net/${pname}/${lib.versions.majorMinor version}/${version}/+download/${pname}-${version}.tar.gz";
-    sha256 = "sha256-w0Nb+L/Os3KPApENoylxCVaCD4FvgmvpfVvwCkt2IDE=";
+    sha256 = "sha256-Gcw7enNIb/TrZEYa0Z04ezHUmfMmc1J+aEH6FlXbhTo=";
   };
 
   propagatedBuildInputs = [ pyspf dnspython authres pymilter ];
@@ -17,10 +18,6 @@ buildPythonApplication rec {
     "spf_engine.policyd_spf"
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py --replace "'/etc'" "'$out/etc'"
-  '';
-
   meta = with lib; {
     homepage = "https://launchpad.net/spf-engine/";
     description = "Postfix policy engine for Sender Policy Framework (SPF) checking";
