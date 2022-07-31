From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: 3.2.6.4 -> 3.2.7
Date: Sun, 31 Jul 2022 10:44:48 +0000
Message-ID: <184196.patch.550f8b9ddd98@nixpkgs.nixlore.dev>
In-Reply-To: <184196@nixpkgs.nixlore.dev>
References: <184196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184196/commits/550f8b9ddd9821a62213523cef094c8fc0c7c355
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/glances/default.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
index 60339bf2e581..495d236b3528 100644
--- a/pkgs/applications/system/glances/default.nix
+++ b/pkgs/applications/system/glances/default.nix
@@ -9,29 +9,16 @@
 
 buildPythonApplication rec {
   pname = "glances";
-  version = "3.2.6.4";
+  version = "3.2.7";
   disabled = isPyPy;
 
   src = fetchFromGitHub {
     owner = "nicolargo";
     repo = "glances";
     rev = "v${version}";
-    sha256 = "sha256-i88bz6AwfDbqC+7yvr7uDofAqBwQmnfoKbt3iJz4Ft8=";
+    sha256 = "sha256-WZDvC95Y6Xc7dOuPJJlJLI4PCZR76pYPl8NGtmxe91o=";
   };
 
-  # Some tests fail in the sandbox (they e.g. require access to /sys/class/power_supply):
-  patches = lib.optional (doCheck && stdenv.isLinux) ./skip-failing-tests.patch
-    ++ lib.optional (doCheck && stdenv.isDarwin)
-    [
-      # Fix "TypeError: unsupported operand type(s) for +=: 'int' and 'NoneType'" on darwin
-      # https://github.com/nicolargo/glances/pull/2082
-      (fetchpatch {
-        name = "fix-typeerror-when-testing-on-darwin.patch";
-        url = "https://patch-diff.githubusercontent.com/raw/nicolargo/glances/pull/2082.patch";
-        sha256 = "sha256-MIePPywZ2dTTqXjf7EJiHlQ7eltiHzgocqrnLeLJwZ4=";
-      })
-    ];
-
   # On Darwin this package segfaults due to mismatch of pure and impure
   # CoreFoundation. This issues was solved for binaries but for interpreted
   # scripts a workaround below is still required.
