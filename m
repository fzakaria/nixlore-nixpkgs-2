From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dictd-db-collector: convert tabs into spaces
Date: Tue, 19 Jan 2021 07:05:56 +0000
Message-ID: <109911.patch.7d41e42904b0@nixpkgs.nixlore.dev>
In-Reply-To: <109911@nixpkgs.nixlore.dev>
References: <109911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109911/commits/7d41e42904b03d80a7b22ad17b2bd39a223f9aa4
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dict/dictd-db-collector.nix | 110 +++++++++++------------
 1 file changed, 55 insertions(+), 55 deletions(-)

diff --git a/pkgs/servers/dict/dictd-db-collector.nix b/pkgs/servers/dict/dictd-db-collector.nix
index 7ab63848815f..f7e98e2890ee 100644
--- a/pkgs/servers/dict/dictd-db-collector.nix
+++ b/pkgs/servers/dict/dictd-db-collector.nix
@@ -11,62 +11,62 @@
 */
 
 let
-	link_arguments = map
-			(x: '' "${x.filename}" '')
-			dictlist;
-	databases = lib.concatStrings (map (x :
-		"${x.name}	${x.filename}\n") dictlist);
-	allow = lib.concatStrings (map (x: "allow ${x}\n") allowList);
-	deny = lib.concatStrings (map (x: "deny ${x}\n") denyList);
-	accessSection = "
-		access {
-			${allow}
-			${deny}
-		}
-	";
-	installPhase = ''
-  	mkdir -p $out/share/dictd
-	cd $out/share/dictd
-	echo "${databases}" >databases.names
-	echo "${accessSection}" > dictd.conf
-	for j in ${toString link_arguments}; do
-		name="$(egrep '	'"$j"\$ databases.names)"
-		name=''${name%	$j}
-		if test -d "$j"; then
-			if test -d "$j"/share/dictd ; then
-				echo "Got store path $j"
-				j="$j"/share/dictd
-			fi
-			echo "Directory reference: $j"
-			i=$(ls "$j""/"*.index)
-			i="''${i%.index}";
-		else
-			i="$j";
-		fi
-		echo "Basename is $i"
-		locale=$(cat "$(dirname "$i")"/locale)
-		base="$(basename "$i")"
-		echo "Locale is $locale"
-		export LC_ALL=$locale
-		export LANG=$locale
-		if test -e "$i".dict.dz; then
-			ln -s "$i".dict.dz
-		else
-			cp "$i".dict .
-			dictzip "$base".dict
-		fi
-		ln -s "$i".index .
-		dictfmt_index2word --locale $locale < "$base".index > "$base".word || true
-		dictfmt_index2suffix --locale $locale < "$base".index > "$base".suffix || true
+  link_arguments = map
+      (x: '' "${x.filename}" '')
+      dictlist;
+  databases = lib.concatStrings (map (x :
+    "${x.name}  ${x.filename}\n") dictlist);
+  allow = lib.concatStrings (map (x: "allow ${x}\n") allowList);
+  deny = lib.concatStrings (map (x: "deny ${x}\n") denyList);
+  accessSection = "
+    access {
+      ${allow}
+      ${deny}
+    }
+  ";
+  installPhase = ''
+    mkdir -p $out/share/dictd
+  cd $out/share/dictd
+  echo "${databases}" >databases.names
+  echo "${accessSection}" > dictd.conf
+  for j in ${toString link_arguments}; do
+    name="$(egrep '  '"$j"\$ databases.names)"
+    name=''${name%  $j}
+    if test -d "$j"; then
+      if test -d "$j"/share/dictd ; then
+        echo "Got store path $j"
+        j="$j"/share/dictd
+      fi
+      echo "Directory reference: $j"
+      i=$(ls "$j""/"*.index)
+      i="''${i%.index}";
+    else
+      i="$j";
+    fi
+    echo "Basename is $i"
+    locale=$(cat "$(dirname "$i")"/locale)
+    base="$(basename "$i")"
+    echo "Locale is $locale"
+    export LC_ALL=$locale
+    export LANG=$locale
+    if test -e "$i".dict.dz; then
+      ln -s "$i".dict.dz
+    else
+      cp "$i".dict .
+      dictzip "$base".dict
+    fi
+    ln -s "$i".index .
+    dictfmt_index2word --locale $locale < "$base".index > "$base".word || true
+    dictfmt_index2suffix --locale $locale < "$base".index > "$base".suffix || true
 
-		echo "database $name {" >> dictd.conf
-		echo "  data $out/share/dictd/$base.dict.dz" >> dictd.conf
-		echo "  index $out/share/dictd/$base.index" >> dictd.conf
-		echo "  index_word $out/share/dictd/$base.word" >> dictd.conf
-		echo "  index_suffix $out/share/dictd/$base.suffix" >> dictd.conf
-		echo "}" >> dictd.conf
-	done
-  	'';
+    echo "database $name {" >> dictd.conf
+    echo "  data $out/share/dictd/$base.dict.dz" >> dictd.conf
+    echo "  index $out/share/dictd/$base.index" >> dictd.conf
+    echo "  index_word $out/share/dictd/$base.word" >> dictd.conf
+    echo "  index_suffix $out/share/dictd/$base.suffix" >> dictd.conf
+    echo "}" >> dictd.conf
+  done
+    '';
 
 in
 
