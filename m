From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/publicsuffix2/default.nix
Date: Sat, 13 May 2023 06:19:17 +0000
Message-ID: <231610.patch.df4ba5f55f52@nixpkgs.nixlore.dev>
In-Reply-To: <231610@nixpkgs.nixlore.dev>
References: <231610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231610/commits/df4ba5f55f523c8c4320fd2cf9fa507383ff8ba1
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/publicsuffix2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/publicsuffix2/default.nix b/pkgs/development/python-modules/publicsuffix2/default.nix
index c491358d6081..71f231f98230 100644
--- a/pkgs/development/python-modules/publicsuffix2/default.nix
+++ b/pkgs/development/python-modules/publicsuffix2/default.nix
@@ -4,6 +4,8 @@ let
 in
 buildPythonPackage {
   pname = "publicsuffix2";
+  # tags have dashes, while the library version does not
+  # see https://github.com/nexB/python-publicsuffix2/issues/12
   version = lib.replaceStrings ["-"] [""] tagVersion;
 
   src = fetchFromGitHub {
