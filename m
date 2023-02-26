From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.caldav: disable on unsupported Python releases
Date: Sun, 26 Feb 2023 23:32:46 +0000
Message-ID: <218529.patch.79aed2701274@nixpkgs.nixlore.dev>
In-Reply-To: <218529@nixpkgs.nixlore.dev>
References: <218529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218529/commits/79aed27012741dc9fab4c37189970b78d4b7b8c4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/caldav/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index 5506656ebbef..b451f4da0c29 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -4,10 +4,10 @@
 , icalendar
 , lxml
 , pytestCheckHook
+, pythonOlder
 , pytz
 , recurring-ical-events
 , requests
-, six
 , tzlocal
 , vobject
 }:
@@ -17,6 +17,7 @@ buildPythonPackage rec {
   version = "1.2.0";
 
   format = "setuptools";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "python-caldav";
@@ -29,7 +30,6 @@ buildPythonPackage rec {
     vobject
     lxml
     requests
-    six
     icalendar
     recurring-ical-events
   ];
