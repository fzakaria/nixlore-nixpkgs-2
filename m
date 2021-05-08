From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.exchangelib: fix build
Date: Sat, 08 May 2021 21:28:52 +0000
Message-ID: <122243.patch.357b7da4c712@nixpkgs.nixlore.dev>
In-Reply-To: <122243@nixpkgs.nixlore.dev>
References: <122243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122243/commits/357b7da4c71257643accf6cee806cf05520fcc94
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exchangelib/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/exchangelib/default.nix b/pkgs/development/python-modules/exchangelib/default.nix
index d29da91af292..bf9ae2284f7d 100644
--- a/pkgs/development/python-modules/exchangelib/default.nix
+++ b/pkgs/development/python-modules/exchangelib/default.nix
@@ -4,7 +4,7 @@
   defusedxml, cached-property, isodate, requests_ntlm, dnspython,
   psutil, requests-mock, pyyaml,
   oauthlib, requests_oauthlib, tzdata,
-  flake8,
+  flake8, backports-zoneinfo
 }:
 
 buildPythonPackage rec {
@@ -27,6 +27,8 @@ buildPythonPackage rec {
     lxml tzlocal tzdata python-dateutil pygments requests-kerberos
     defusedxml cached-property isodate requests_ntlm dnspython
     oauthlib requests_oauthlib
+  ] ++ lib.optionals (pythonOlder "3.9") [
+    backports-zoneinfo
   ];
 
   meta = with lib; {
