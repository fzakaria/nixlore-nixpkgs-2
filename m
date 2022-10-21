From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs.formats.edn: Add edn_to_nix helper
Date: Fri, 21 Oct 2022 18:53:14 +0000
Message-ID: <197096.patch.fffb4e573149@nixpkgs.nixlore.dev>
In-Reply-To: <197096@nixpkgs.nixlore.dev>
References: <197096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197096/commits/fffb4e5731497c76bcdc088045c2da810360eae4
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/formats/edn/edn_to_nix.clj | 43 ++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100755 pkgs/pkgs-lib/formats/edn/edn_to_nix.clj

diff --git a/pkgs/pkgs-lib/formats/edn/edn_to_nix.clj b/pkgs/pkgs-lib/formats/edn/edn_to_nix.clj
new file mode 100755
index 000000000000..b070b181670b
--- /dev/null
+++ b/pkgs/pkgs-lib/formats/edn/edn_to_nix.clj
@@ -0,0 +1,43 @@
+#!/usr/bin/env bb
+(ns edn-to-nix
+  (:require [clojure.string :as str]
+            [clojure.edn :as edn]))
+
+(defn kw->str [kw]
+  (str (when-let [n (namespace kw)] (str n "/")) (name kw)))
+
+(comment
+  (kw->str :foo)
+  (kw->str :foo/bar))
+
+(defn edn-to-nix [edn]
+  (cond (map? edn) (if (every? keyword? (keys edn) )
+                     ;; simple map with only keywords keys -> nix attrset
+                     (str "{" (str/join " " (map (fn [[k v]] (str (pr-str (kw->str k)) " = " (edn-to-nix v) ";")) edn)) "}")
+                     ;; complex map with non-keyword keys -> mkMap
+                     (str "(mkMap [" (str/join " " (map (fn [[k v]] (str "(mkKV " (edn-to-nix k) " " (edn-to-nix v) ")")) edn)) "])")
+                     )
+        (vector? edn) (str "[" (str/join " " (map edn-to-nix edn)) "]")
+        (set? edn) (str "(mkSet [" (str/join " " (map edn-to-nix edn)) "])")
+        (list? edn) (str "(mkList [" (str/join " " (map edn-to-nix edn)) "])")
+        (keyword? edn) (str "(mkKeyword \"" (kw->str edn) "\")")
+        (symbol? edn) (str "(mkSymbol \"" (str edn) "\")")
+        (nil? edn) "null"
+        (or (string? edn)
+            (int? edn)
+            (float? edn)
+            (boolean? edn)) (pr-str edn)
+        :else (str "(mkRaw " (pr-str edn) ")")))
+
+(defn edn-file-to-nix [path]
+  (-> path
+      slurp
+      edn/read-string
+      edn-to-nix
+      print))
+
+(defn -main [& args]
+  (edn-file-to-nix (first args)))
+
+(when (= *file* (System/getProperty "babashka.file"))
+  (apply -main *command-line-args*))
