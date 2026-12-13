From: "kdj" <142713268+kshg9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searxng: 0-unstable-2026-10-25 -> 0-unstable-2026-12-12
Date: Sun, 13 Dec 2026 19:09:04 +0000
Message-ID: <601973.patch.6269564be6c9@nixpkgs.nixlore.dev>
In-Reply-To: <601973@nixpkgs.nixlore.dev>
References: <601973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601973/commits/6269564be6c9ddd8ee695d7054985a57104de469
X-GitHub-Login: kshg9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 7f2dd08a9c37..e600d5e647a1 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -12,20 +12,23 @@ let
 in
 python.pkgs.buildPythonPackage (finalAttrs: {
   pname = "searxng";
-  version = "0-unstable-2026-10-25";
+  version = "0-unstable-2026-12-12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "searxng";
     repo = "searxng";
-    rev = "54ca1d9cfb08674f66261d7f351b063558dfcc62";
-    hash = "sha256-Mc95iuzXuhyPZX4IPnNLjarLZ+exqE7pYOx77TdtT40=";
+    rev = "24d2ed53d4df3d2693700beae5c2db3a610e67e3";
+    hash = "sha256-UUCYq7VbEhBKBByWzTl1n3OXbsS208/0ciJ2taPylYM=";
   };
 
   postPatch = ''
     # some of them will be fixed with https://github.com/NixOS/nixpkgs/pull/554025
     sed -i requirements.txt \
       -e 's/certifi==.*/certifi/' \
+      -e 's/babel==.*/babel/' \
+      -e 's/python-dateutil==.*/python-dateutil/' \
+      -e 's/markdown-it-py==.*/markdown-it-py/' \
       -e 's/lxml==.*/lxml/' \
       -e 's/pygments==.*/pygments/' \
       -e 's/curl_cffi==.*/curl_cffi/' \
