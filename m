From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timetagger: Fix main script
Date: Mon, 15 May 2023 13:51:46 +0000
Message-ID: <232049.patch.b2991e166463@nixpkgs.nixlore.dev>
In-Reply-To: <232049@nixpkgs.nixlore.dev>
References: <232049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232049/commits/b2991e166463442d6dcbb78da2ddb5a441bcd93f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package did not work anymore because the file `run.py` did not exist
anymore.
This patch fixes the package to the use the default __main__.py from the
timetagger project.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/servers/timetagger/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/timetagger/default.nix b/pkgs/servers/timetagger/default.nix
index 8505a897a675..64ecb81da5b1 100644
--- a/pkgs/servers/timetagger/default.nix
+++ b/pkgs/servers/timetagger/default.nix
@@ -19,10 +19,13 @@ python3.pkgs.buildPythonApplication {
   ];
 
   format = "custom";
+
   installPhase = ''
     mkdir -p $out/bin
     echo "#!${python3.interpreter}" >> $out/bin/timetagger
-    cat timetagger/__main__.py >> $out/bin/timetagger
+    cat ${python3.pkgs.timetagger.src}/timetagger/__main__.py >> $out/bin/timetagger
+    cat run.py >> $out/bin/timetagger
+    sed -Ei 's,0\.0\.0\.0:80,${addr}:${toString port},' $out/bin/timetagger
     chmod +x $out/bin/timetagger
     wrapProgram $out/bin/timetagger \
       --set TIMETAGGER_BIND "${addr}:${toString port}"
