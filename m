From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.watchdog-gevent: fix test
Date: Sun, 13 Dec 2026 17:28:11 +0000
Message-ID: <601938.patch.0ab3911f38d9@nixpkgs.nixlore.dev>
In-Reply-To: <601938@nixpkgs.nixlore.dev>
References: <601938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601938/commits/0ab3911f38d977e2e7869b14fa0809901a04a954
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Watchdog 7.x will not emit ModifiedEvent for empty files,
so we adapt the test to produce a non-empty file.
---
 pkgs/development/python-modules/watchdog-gevent/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/watchdog-gevent/default.nix b/pkgs/development/python-modules/watchdog-gevent/default.nix
index 7751a7af74ed..74169cc84cbd 100644
--- a/pkgs/development/python-modules/watchdog-gevent/default.nix
+++ b/pkgs/development/python-modules/watchdog-gevent/default.nix
@@ -25,6 +25,7 @@ buildPythonPackage rec {
       -e 's:--cov-report html::'
 
     substituteInPlace tests/test_observer.py \
+      --replace-fail 'subprocess.run(["touch", __file__])' 'subprocess.run(["cp", "setup.py", __file__])' \
       --replace-fail 'events == [FileModifiedEvent(__file__)]' 'FileModifiedEvent(__file__) in events'
   '';
 
