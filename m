From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Use upstream direnv release
Date: Tue, 04 Jul 2023 02:16:04 +0000
Message-ID: <241386.patch.8877785acb45@nixpkgs.nixlore.dev>
In-Reply-To: <241386@nixpkgs.nixlore.dev>
References: <241386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241386/commits/8877785acb4531d9dc4a1e8610b96be33a051d0e
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xo/xonsh/xontribs/xonsh-direnv/default.nix   | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix
index a62d38a67ef1..adf2aba7cae5 100644
--- a/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix
+++ b/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix
@@ -9,25 +9,15 @@
 
 buildPythonPackage rec {
   pname = "xonsh-direnv";
-  version = "1.7.0";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
-    owner = "greg-hellings";
+    owner = "74th";
     repo = pname;
     rev = version;
-    hash = "sha256-LPSYUK07TQuTI+u0EmUuGL48znUfRDVGEIS/mmzcETU=";
+    hash = "sha256-bp1mK+YO9htEQcRSD5wJkAZtQKK2t3IOW7Kdc6b8Lb0=";
   };
 
-  prePatch = ''
-    substituteInPlace xontrib/direnv.xsh \
-      --replace '__direnv_post_rc()' \
-                '__direnv_post_rc(**kwargs)' \
-      --replace '__direnv_chdir(olddir: str, newdir: str)' \
-                '__direnv_chdir(olddir: str, newdir: str, **kwargs)' \
-      --replace '__direnv_postcommand(cmd: str, rtn: int, out: str or None, ts: list)' \
-                '__direnv_postcommand(cmd: str, rtn: int, out: str or None, ts: list, **kwargs)'
-  '';
-
   propagatedBuildInputs = [
     direnv
   ];
