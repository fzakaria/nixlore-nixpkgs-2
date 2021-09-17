From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: inherit NIX_BUILD_CORES for test suite
Date: Fri, 17 Sep 2021 23:18:34 +0000
Message-ID: <138340.patch.b81ef19d9400@nixpkgs.nixlore.dev>
In-Reply-To: <138340@nixpkgs.nixlore.dev>
References: <138340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138340/commits/b81ef19d94004db513bfb8b63d27c59f971c96f5
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"auto" will impurely detect how many threads are available.
Running the test suite with 128 threads will also consume about
40GB of ram.
---
 pkgs/servers/home-assistant/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 9cd83d69eec3..866bbe25a866 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -743,7 +743,7 @@ in with py.pkgs; buildPythonApplication rec {
 
   pytestFlagsArray = [
     # parallelize test run
-    "--numprocesses auto"
+    "--numprocesses $NIX_BUILD_CORES"
     # assign tests grouped by file to workers
     "--dist loadfile"
     # retry racy tests that end in "RuntimeError: Event loop is closed"
