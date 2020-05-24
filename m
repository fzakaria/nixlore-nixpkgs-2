From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sigal: Fix negation error, disable if python is older than 3.6
Date: Sun, 24 May 2020 08:54:06 +0000
Message-ID: <88759.patch.81fc80a56255@nixpkgs.nixlore.dev>
In-Reply-To: <88759@nixpkgs.nixlore.dev>
References: <88759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88759/commits/81fc80a5625531be912bcccc5a42cf94a2765e39
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/misc/sigal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/sigal/default.nix b/pkgs/applications/misc/sigal/default.nix
index 46d2f3e76214..f2333aa99420 100644
--- a/pkgs/applications/misc/sigal/default.nix
+++ b/pkgs/applications/misc/sigal/default.nix
@@ -9,7 +9,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "0l07p457svznirz7qllgyl3qbhiisv7klhz7cbdw6417hxf9bih8";
   };
 
-  disabled = python3Packages.pythonAtLeast "3.6.0";
+  disabled = !(python3Packages.pythonAtLeast "3.6");
 
   checkInputs = with python3Packages; [ pytest ];
   propagatedBuildInputs = with python3Packages; [
