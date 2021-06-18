From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: add $SUBSTITUTE_ERROR to error on missing substitute
Date: Fri, 18 Jun 2021 18:33:21 +0000
Message-ID: <127385.patch.7d6507bbacfe@nixpkgs.nixlore.dev>
In-Reply-To: <127385@nixpkgs.nixlore.dev>
References: <127385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127385/commits/7d6507bbacfe08e42c4926e89e9ac1d7a528256b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv/stdenv.chapter.md | 2 ++
 pkgs/stdenv/generic/setup.sh | 1 +
 2 files changed, 3 insertions(+)

diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 4daeaf7c8c24..62929cf31d5e 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -817,6 +817,8 @@ substitute ./foo.in ./foo.out \
     --subst-var someVar
 ```
 
+For debugging purposes the environment variable ``SUBSTITUTE_ERROR`` can be set to anything which aborts incase a none match was encountered.
+
 ### `substituteInPlace` \<file\> \<subs\> {#fun-substituteInPlace}
 
 Like `substitute`, but performs the substitutions in place on the file \<file\>.
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index a73474c952e5..bd341fe41a3b 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -672,6 +672,7 @@ substituteStream() {
                 if [ "$pattern" != "$replacement" ]; then
                     if [ "${!var}" == "$savedvar" ]; then
                         echo "substituteStream(): WARNING: pattern '$pattern' doesn't match anything in $description" >&2
+                        [[ -n ${SUBSTITUTE_ERROR:-} ]] && return 1
                     fi
                 fi
                 ;;
