From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] fixup! texlive: add new tlpdb parser
Date: Sun, 02 May 2021 13:32:20 +0000
Message-ID: <121511.patch.eff53805b449@nixpkgs.nixlore.dev>
In-Reply-To: <121511@nixpkgs.nixlore.dev>
References: <121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121511/commits/eff53805b449e469840cc52a9a63b8694e135e7f
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tex/texlive/texlive-snapshot.tlpdb.json            | 10 +++++-----
 pkgs/tools/typesetting/tex/texlive/tlpdb2json.pl       |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/texlive-snapshot.tlpdb.json b/pkgs/tools/typesetting/tex/texlive/texlive-snapshot.tlpdb.json
index a1e76c2afee9..0787036d4a1d 100644
--- a/pkgs/tools/typesetting/tex/texlive/texlive-snapshot.tlpdb.json
+++ b/pkgs/tools/typesetting/tex/texlive/texlive-snapshot.tlpdb.json
@@ -17389,7 +17389,7 @@
     "hash":"sha512-wPVx672XbVX+dS6bTGHo5E5sz0CGWSsWYYlY2TYmd3fYgl38LJJx9v3bNiD1S8qgRfiVExoxES4GYVLyB0jlSQ=="
    },
    "postactions":[
-    null
+    "tlpkg/tlpostcode/dvipdfmx.pl"
    ],
    "revision":"58645",
    "run":{
@@ -24262,7 +24262,7 @@
     "hash":"sha512-Re2vZFvOxKiEltF+SXs5Jnvb/TsRLmi7eKpsgfww3C/58UyYBSakRONqnf73X3rfOsM8PPKft7CAp9Q8hGGtxw=="
    },
    "postactions":[
-    null
+    "tlpkg/tlpostcode/haranoaji-tlpost.pl"
    ],
    "revision":"57574",
    "run":{
@@ -41366,7 +41366,7 @@
     "hash":"sha512-Qufw7qsQALLEnXFMQEBeAIzHsIZIvawbrI9UWbxk6z/W+1Jvq7vCx3dKGxKr03OW44nnyQNR66kqWu71OsPlWA=="
    },
    "postactions":[
-    null
+    "tlpkg/tlpostcode/ptex-fontmaps-tlpost.pl"
    ],
    "revision":"57239",
    "run":{
@@ -41399,7 +41399,7 @@
     "hash":"sha512-gzKOrTRGxB5CaHgZ2d3dbxmsApL9wbqZ6qmnWtni+tigXiN3wZbWBek2DTg4gRlNA5MNKGycQXBu6oOdGdbuZg=="
    },
    "postactions":[
-    null
+    "tlpkg/tlpostcode/ptex2pdf-tlpost.pl"
    ],
    "revision":"58632",
    "run":{
@@ -52421,7 +52421,7 @@
     }
    ],
    "postactions":[
-    null
+    "tlpkg/tlpostcode/xetex.pl"
    ],
    "revision":"57972",
    "run":{
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb2json.pl b/pkgs/tools/typesetting/tex/texlive/tlpdb2json.pl
index a10fabde04fc..2fd56d77095e 100644
--- a/pkgs/tools/typesetting/tex/texlive/tlpdb2json.pl
+++ b/pkgs/tools/typesetting/tex/texlive/tlpdb2json.pl
@@ -202,7 +202,7 @@ sub parse_execute {
 
   # postaction script file=:
   if ($key eq 'postaction' and $action eq 'script') {
-    my $file;
+    my $file = $data{'file'};
     delete $data{'file'};
     die "Unexpected arguments in $key $action.\n" if %data;
     return ('postactions', $file);
