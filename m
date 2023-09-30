From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neil: Clojure tools not yet in expected location
Date: Sat, 30 Sep 2023 01:48:25 +0000
Message-ID: <258132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258132
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> neil 
Clojure tools not yet in expected location: /nix/store/7hg59lbjp73hwcsainb5184c5m4jqq23-babashka-1.3.181/clojure_tools/clojure-tools-1.11.1.1347.jar
Downloading https://download.clojure.org/install/clojure-tools-1.11.1.1347.zip to /nix/store/7hg59lbjp73hwcsainb5184c5m4jqq23-babashka-1.3.181/clojure_tools/tools.zip
:borkdude.deps/direct-download /nix/store/7hg59lbjp73hwcsainb5184c5m4jqq23-babashka-1.3.181/clojure_tools/tools.zip (Read-only file system)
----- Error --------------------------------------------------------------------
Type:     java.lang.Exception
Message:  Error: Cannot download Clojure tools. Please download manually from https://download.clojure.org/install/clojure-tools-1.11.1.1347.zip to /nix/store/7hg59lbjp73hwcsainb5184c5m4jqq23-babashka-1.3.181/clojure_tools/tools.zip
Location: /nix/store/m160d7av2rxy8ac6n6ji0ijz75dmq1rf-neil-0.1.55/bin/.neil-wrapped:8:1

----- Context ------------------------------------------------------------------
 4: ;; DO NOT EDIT DIRECTLY. GENERATED FROM scr/babashka/neil.clj
 5: 
 6: (require '[babashka.deps :as deps])
 7: 
 8: (deps/add-deps '{:deps {borkdude/rewrite-edn {:mvn/version "0.2.0"}
    ^--- Error: Cannot download Clojure tools. Please download manually from https://download.clojure.org/install/clojure-tools-1.11.1.1347.zip to /nix/store/7hg59lbjp73hwcsainb5184c5m4jqq23-babashka-1.3.181/clojure_tools/tools.zip
 9:                         org.babashka/spec.alpha {:git/url "https://github.com/babashka/spec.alpha"
10:                                                  :git/sha "1a841c4cc1d4f6dab7505a98ed2d532dd9d56b78"}
11:                         io.github.seancorfield/deps-new {:git/tag "v0.4.13" :git/sha "879c4eb"}
12:                         org.babashka/cli
13:                         #_{:local/root "/Users/borkdude/dev/cli"}

----- Stack trace --------------------------------------------------------------
babashka.impl.deps/add-deps/fn--27052           - <built-in>
borkdude.deps/clojure-tools-install!            - <built-in>
borkdude.deps/-main/fn--5991                    - <built-in>
borkdude.deps/-main                             - <built-in>
clojure.core/apply                              - <built-in>
... (run with --debug to see elided elements)
clojure.core/apply                              - <built-in>
clojure.core/with-bindings*                     - <built-in>
babashka.impl.deps/add-deps/fn--27055           - <built-in>
babashka.impl.deps/add-deps                     - <built-in>
user                                            - /nix/store/m160d7av2rxy8ac6n6ji0ijz75dmq1rf-neil-0.1.55/bin/.neil-wrapped:8:1
```
Looks like neil is trying to fetch newer cljoure_tools from internet?

cc @jlesquembre

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258132
