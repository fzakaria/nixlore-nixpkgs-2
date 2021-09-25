From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: 3.0.6 -> 3.1.3, python3Packages.thinc: 8.0.3 -> 8.0.10
Date: Sat, 25 Sep 2021 20:59:30 +0000
Message-ID: <139142.c927182113@nixpkgs.nixlore.dev>
In-Reply-To: <139142@nixpkgs.nixlore.dev>
References: <139142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139142#issuecomment-927182113
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i made a update script for spacy
```diff
diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index 376686e0a6e..d4fb49be9f1 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -72,7 +72,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "spacy" ];
 
-  passthru.tests.annotation = callPackage ./annotation-test { };
+  passthru = {
+    tests.annotation = callPackage ./annotation-test { };
+    updateScript = ./update.sh;
+  };
 
   meta = with lib; {
     description = "Industrial-strength Natural Language Processing (NLP) with Python and Cython";
diff --git a/pkgs/development/python-modules/spacy/update.sh b/pkgs/development/python-modules/spacy/update.sh
new file mode 100755
index 00000000000..311d8a1ba5b
--- /dev/null
+++ b/pkgs/development/python-modules/spacy/update.sh
@@ -0,0 +1,51 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix-update -p nix-prefetch-scripts
+set -u -o pipefail
+
+nix-update python3Packages.spacy
+nix-update python3Packages.spacy-alignments
+nix-update python3Packages.spacy-legacy
+nix-update python3Packages.spacy-pkuseg
+nix-update python3Packages.spacy-transformers
+
+nixpkgs="$(git rev-parse --show-toplevel)"
+json_path="$nixpkgs/pkgs/development/python-modules/spacy/models.json"
+
+compat=$(curl -s https://raw.githubusercontent.com/explosion/spacy-models/master/compatibility.json)
+pnames=$(echo $compat | jq  -r '.[] | first(.[]) | keys | .[]')
+model_ver=$(echo $compat | jq -r '.[] | first(.[] | .[][])')
+old_model_ver=$(cat $json_path | jq -r 'first(.[]).version')
+
+# the models are many gigabytes so dont download them if there's no update
+if [[ $model_ver == $old_model_ver ]]; then
+	exit
+fi
+
+exit
+declare -A licenses
+licenses["GNU GPL 3.0"]="gpl3Only"
+licenses["MIT"]="mit"
+licenses["CC BY-NC-SA 3.0"]="cc-by-nc-sa-30"
+licenses["CC BY-SA 4.0"]="cc-by-sa-40"
+
+echo "[" > "$json_path"
+
+for i in $pnames; do
+	meta=$(curl --fail -s "https://raw.githubusercontent.com/explosion/spacy-models/master/meta/$i-$model_ver.json")
+	if [[ -z $meta ]]; then echo "$i-$model_ver doesn't exist"; else
+		license=$(echo $meta | jq -r '.license')
+		sha256=$(nix-prefetch-url --type sha256 "https://github.com/explosion/spacy-models/releases/download/$i-$model_ver/$i-$model_ver.tar.gz")
+    cat << EOF >> $json_path
+	{
+		"pname": "$i",
+		"version": "$model_ver",
+		"sha256": "$sha256",
+		"license": "${licenses["$license"]}"
+	},
+EOF
+	fi
+done
+
+# Remove last .
+sed -i '$ s/.$//' $json_path
+echo "]" >> "$json_path"
```
Please add
```
Co-authored-by: Artturi <Artturin@artturin.com>
```
to the commit message
