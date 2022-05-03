From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salt: 3004.1 -> unstable-2022-05-03
Date: Tue, 03 May 2022 20:09:40 +0000
Message-ID: <171440.patch.49806565b6e2@nixpkgs.nixlore.dev>
In-Reply-To: <171440@nixpkgs.nixlore.dev>
References: <171440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171440/commits/49806565b6e24405fd9b00dff8e6c79f1e819421
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

salt failed to run since the last jinja update to 3.1.

I tried applying the patches from upstream, but they failed to apply
cleanly, salt 3004.1 seems to expect jinja 2.x, so I updated to the
latest commit instead.
---
 pkgs/tools/admin/salt/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
index 774ea6c8cfa7..5a29ac032657 100644
--- a/pkgs/tools/admin/salt/default.nix
+++ b/pkgs/tools/admin/salt/default.nix
@@ -1,4 +1,5 @@
 { lib
+, fetchFromGitHub
 , python3
 , openssl
   # Many Salt modules require various Python modules to be installed,
@@ -22,11 +23,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "salt";
-  version = "3004.1";
+  # Unstable because 3004.1 is not compatible with jinja2 3.1
+  version = "unstable-2022-05-03";
 
-  src = py.pkgs.fetchPypi {
-    inherit pname version;
-    hash = "sha256-fzRKJDJkik8HjapazMaNzf/hCVzqE+wh5QQTVg8Ewpg=";
+  src = fetchFromGitHub {
+    owner = "saltstack";
+    repo = pname;
+    rev = "72a673ba2c24651dcd88c825f0a60f081b4ae665";
+    hash = "sha256-dqYbU1pu/K+yQZX7AlS7N5dz/Dm22GTTD5Tzs4k7TPI=";
   };
 
   propagatedBuildInputs = with py.pkgs; [
