From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamdeck-ui: 3.0.1 -> 3.1.0
Date: Fri, 08 Sep 2023 03:13:52 +0000
Message-ID: <253940.patch.2bd225218359@nixpkgs.nixlore.dev>
In-Reply-To: <253940@nixpkgs.nixlore.dev>
References: <253940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253940/commits/2bd2252183593fefdbadf4aeed1cbadcafb135ca
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/streamdeck-ui/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
index 94d2791530a9..5685dea60823 100644
--- a/pkgs/applications/misc/streamdeck-ui/default.nix
+++ b/pkgs/applications/misc/streamdeck-ui/default.nix
@@ -10,13 +10,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "streamdeck-ui";
-  version = "3.0.1";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     repo = "streamdeck-linux-gui";
     owner = "streamdeck-linux-gui";
     rev = "v${version}";
-    sha256 = "sha256-nLtWExxufxT5nRiEYLGNeMhFhvlGzYKA+crA74Yt4ck=";
+    sha256 = "sha256-AIE9j022L4WSlHBAu3TT5uE4Ilgk/jYSmU03K8Hs8xY=";
   };
 
   patches = [
@@ -87,14 +87,10 @@ python3Packages.buildPythonApplication rec {
   nativeCheckInputs = [
     xvfb-run
     python3Packages.pytest
-    python3Packages.hypothesis-auto
   ];
 
-  # Ignored tests are not in a running or passing state.
-  # Revisit these ignored tests on each update.
   checkPhase = ''
-    xvfb-run pytest tests \
-      --ignore=tests/test_api.py
+    xvfb-run pytest tests
   '';
 
   meta = with lib; {
