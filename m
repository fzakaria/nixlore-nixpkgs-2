From: "Matej Urbas" <matej.urbas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python39Packages.sqlite-utils: click 8.x compat
Date: Fri, 05 Nov 2021 22:04:42 +0000
Message-ID: <144804.patch.a59f6a692c25@nixpkgs.nixlore.dev>
In-Reply-To: <144804@nixpkgs.nixlore.dev>
References: <144804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144804/commits/a59f6a692c254624c0b520f03b4e060aeef78ea8
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlite-utils/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/sqlite-utils/default.nix b/pkgs/development/python-modules/sqlite-utils/default.nix
index b2715b4d29ed..b5a644823f2c 100644
--- a/pkgs/development/python-modules/sqlite-utils/default.nix
+++ b/pkgs/development/python-modules/sqlite-utils/default.nix
@@ -24,6 +24,9 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace setup.py \
       --replace '"pytest-runner"' ""
+
+    # compatibility with click 8.x (see https://github.com/simonw/sqlite-utils/pull/337)
+    substituteInPlace sqlite_utils/cli.py --replace 'multiple=True,' 'multiple=True,default=(),'
   '';
 
   propagatedBuildInputs = [
