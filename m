From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] sourcehut.todosrht: 0.72.2 -> 0.74.0
Date: Wed, 23 Nov 2022 23:02:09 +0000
Message-ID: <202608.patch.908447e57f76@nixpkgs.nixlore.dev>
In-Reply-To: <202608@nixpkgs.nixlore.dev>
References: <202608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202608/commits/908447e57f76998e2086f146ced7ac3091aa0cd9
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/todosrht/0001-schema-fix-typo.patch     | 13 +++++++++++++
 .../version-management/sourcehut/todo.nix           | 10 +++++++---
 2 files changed, 20 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/version-management/sourcehut/patches/todosrht/0001-schema-fix-typo.patch

diff --git a/pkgs/applications/version-management/sourcehut/patches/todosrht/0001-schema-fix-typo.patch b/pkgs/applications/version-management/sourcehut/patches/todosrht/0001-schema-fix-typo.patch
new file mode 100644
index 000000000000..ad3e7ec5256c
--- /dev/null
+++ b/pkgs/applications/version-management/sourcehut/patches/todosrht/0001-schema-fix-typo.patch
@@ -0,0 +1,13 @@
+diff --git a/schema.sql b/schema.sql
+index 33623d2..89617a4 100644
+--- a/schema.sql
++++ b/schema.sql
+@@ -355,7 +355,7 @@ CREATE TABLE user_webhook_subscription (
+ 	created timestamp without time zone NOT NULL,
+ 	url character varying(2048) NOT NULL,
+ 	events character varying NOT NULL,
+-	user_id integer REFERENCES "user"(id), ON DELETE CASCADE
++	user_id integer REFERENCES "user"(id) ON DELETE CASCADE,
+ 	token_id integer REFERENCES oauthtoken(id) ON DELETE CASCADE
+ );
+ 
diff --git a/pkgs/applications/version-management/sourcehut/todo.nix b/pkgs/applications/version-management/sourcehut/todo.nix
index b6e4f8c33110..be7ee9e1cc7e 100644
--- a/pkgs/applications/version-management/sourcehut/todo.nix
+++ b/pkgs/applications/version-management/sourcehut/todo.nix
@@ -14,15 +14,17 @@
 
 buildPythonPackage rec {
   pname = "todosrht";
-  version = "0.72.2";
+  version = "0.74.0";
 
   src = fetchFromSourcehut {
     owner = "~sircmpwn";
     repo = "todo.sr.ht";
     rev = version;
-    sha256 = "sha256-FLjVO8Y/9s2gFfMXwcY7Rj3WNzPEBYs1AEjiVZFWsT8=";
+    sha256 = "sha256-/5ztB7FWWN9r0JkaNnSseJ8v/keLdRYIts8HpvX8i58=";
   };
 
+  patches = [ ./patches/todosrht/0001-schema-fix-typo.patch ];
+
   postPatch = ''
     substituteInPlace Makefile \
       --replace "all: api" ""
@@ -32,7 +34,7 @@ buildPythonPackage rec {
     inherit src version;
     pname = "todosrht-api";
     modRoot = "api";
-    vendorSha256 = "sha256-LB1H4jwnvoEyaaYJ09NI/M6IkgZwRet/fkso6b9EPV0=";
+    vendorSha256 = "sha256-rvfG5F6ez8UM0dYVhKfzwtb7ZEJlaKMBAfKDbo3Aofc=";
   } // import ./fix-gqlgen-trimpath.nix { inherit unzip; });
 
   propagatedBuildInputs = [
@@ -48,6 +50,8 @@ buildPythonPackage rec {
   '';
 
   postInstall = ''
+    mkdir -p $out/bin $out/share/sql
+    cp schema.sql $out/share/sql/todo-schema.sql
     ln -s ${todosrht-api}/bin/api $out/bin/todosrht-api
   '';
 
