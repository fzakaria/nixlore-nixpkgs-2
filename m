From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.python-telegram-bot: add changelog to meta
Date: Mon, 09 Jan 2023 20:42:32 +0000
Message-ID: <209935.patch.a0389fe5c691@nixpkgs.nixlore.dev>
In-Reply-To: <209935@nixpkgs.nixlore.dev>
References: <209935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209935/commits/a0389fe5c691f80bb794a0aa9731d5e4ad6752ac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-telegram-bot/default.nix         | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
index 88cb826dbbf0..f9154729bdb3 100644
--- a/pkgs/development/python-modules/python-telegram-bot/default.nix
+++ b/pkgs/development/python-modules/python-telegram-bot/default.nix
@@ -43,9 +43,11 @@ buildPythonPackage rec {
       --replace "tornado==6.1" "tornado"
   '';
 
-  setupPyGlobalFlags = [ "--with-upstream-urllib3" ];
+  setupPyGlobalFlags = [
+    "--with-upstream-urllib3"
+  ];
 
-  # tests not included with release
+  # Tests not included with release
   doCheck = false;
 
   pythonImportsCheck = [
@@ -55,6 +57,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library to interface with the Telegram Bot API";
     homepage = "https://python-telegram-bot.org";
+    changelog = "https://github.com/python-telegram-bot/python-telegram-bot/blob/v${version}/CHANGES.rst";
     license = licenses.lgpl3Only;
     maintainers = with maintainers; [ veprbl pingiun ];
   };
