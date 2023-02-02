From: "Abhishek Adhikari" <abhiayush23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] updated indentation to spaces
Date: Thu, 02 Feb 2023 13:19:36 +0000
Message-ID: <214182.patch.b9e804ec88f0@nixpkgs.nixlore.dev>
In-Reply-To: <214182@nixpkgs.nixlore.dev>
References: <214182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214182/commits/b9e804ec88f0527c80dc22124ce47d5d68086cf2
X-GitHub-Login: sith-lord-vader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/elasticsearch/8.x.nix | 34 +++++++++++------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/servers/search/elasticsearch/8.x.nix b/pkgs/servers/search/elasticsearch/8.x.nix
index 258f29d2a426..8490f2a59a39 100644
--- a/pkgs/servers/search/elasticsearch/8.x.nix
+++ b/pkgs/servers/search/elasticsearch/8.x.nix
@@ -36,13 +36,13 @@ stdenv.mkDerivation rec {
   patches = [ ./es-home-6.x.patch ];
 
   postPatch = ''
-    		substituteInPlace bin/elasticsearch-env --replace \
-    			"ES_CLASSPATH=\"\$ES_HOME/lib/*\"" \
-    			"ES_CLASSPATH=\"$out/lib/*\""
-    		substituteInPlace bin/elasticsearch-cli --replace \
-    			"ES_CLASSPATH=\"\$ES_CLASSPATH:\$ES_HOME/\$additional_classpath_directory/*\"" \
-    			"ES_CLASSPATH=\"\$ES_CLASSPATH:$out/\$additional_classpath_directory/*\""
-    	'';
+    substituteInPlace bin/elasticsearch-env --replace \
+      "ES_CLASSPATH=\"\$ES_HOME/lib/*\"" \
+      "ES_CLASSPATH=\"$out/lib/*\""
+    substituteInPlace bin/elasticsearch-cli --replace \
+      "ES_CLASSPATH=\"\$ES_CLASSPATH:\$ES_HOME/\$additional_classpath_directory/*\"" \
+      "ES_CLASSPATH=\"\$ES_CLASSPATH:$out/\$additional_classpath_directory/*\""
+  '';
 
   nativeBuildInputs = [ makeWrapper ]
     ++ lib.optional (!stdenv.hostPlatform.isDarwin) autoPatchelfHook;
@@ -52,16 +52,16 @@ stdenv.mkDerivation rec {
   runtimeDependencies = [ zlib ];
 
   installPhase = ''
-    		mkdir -p $out
-    		cp -R bin config lib modules plugins $out
-    		chmod +x $out/bin/*
-    		substituteInPlace $out/bin/elasticsearch \
-    			--replace 'bin/elasticsearch-keystore' "$out/bin/elasticsearch-keystore"
-    		wrapProgram $out/bin/elasticsearch \
-    			--prefix PATH : "${makeBinPath [ util-linux coreutils gnugrep ]}" \
-    			--set ES_JAVA_HOME "${jre_headless}"
-    		wrapProgram $out/bin/elasticsearch-plugin --set ES_JAVA_HOME "${jre_headless}"
-    	'';
+    mkdir -p $out
+    cp -R bin config lib modules plugins $out
+    chmod +x $out/bin/*
+    substituteInPlace $out/bin/elasticsearch \
+      --replace 'bin/elasticsearch-keystore' "$out/bin/elasticsearch-keystore"
+    wrapProgram $out/bin/elasticsearch \
+      --prefix PATH : "${makeBinPath [ util-linux coreutils gnugrep ]}" \
+      --set ES_JAVA_HOME "${jre_headless}"
+    wrapProgram $out/bin/elasticsearch-plugin --set ES_JAVA_HOME "${jre_headless}"
+  '';
 
   passthru = { enableUnfree = true; };
 
