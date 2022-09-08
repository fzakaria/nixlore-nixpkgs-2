From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: 0.9.160 -> 0.9.162
Date: Thu, 08 Sep 2022 06:17:13 +0000
Message-ID: <190206.c1240271705@nixpkgs.nixlore.dev>
In-Reply-To: <190206@nixpkgs.nixlore.dev>
References: <190206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190206#issuecomment-1240271705
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One dependency of babashka, `neil` seems to be broken or missing a runtime dependency
```
[nix-shell:~/.cache/nixpkgs-review/pr-190206]$ ./results/neil/bin/neil --help
----- Error --------------------------------------------------------------------
Type:     java.lang.Exception
Message:  Couldn't find 'java'. Please set JAVA_HOME.
Location: /nix/store/20qysba82pndzkaa1k91nblar4c8wm11-neil-0.1.36/bin/.neil-wrapped:8:1

----- Context ------------------------------------------------------------------
 4: ;; DO NOT EDIT DIRECTLY. GENERATED FROM scr/babashka/neil.clj
 5: 
 6: (require '[babashka.deps :as deps])
 7: 
 8: (deps/add-deps '{:deps {borkdude/rewrite-edn {:mvn/version "0.2.0"}
    ^--- Couldn't find 'java'. Please set JAVA_HOME.
 9:                         org.babashka/spec.alpha {:git/url "https://github.com/babashka/spec.alpha"
10:                                                  :git/sha "1a841c4cc1d4f6dab7505a98ed2d532dd9d56b78"}
11:                         org.corfield/deps-new {:git/url "https://github.com/borkdude/deps-new"
12:                                                :git/sha "76259a27c57dba4530671a3d18c610ed904297d7"}
13:                         org.babashka/cli

----- Stack trace --------------------------------------------------------------
borkdude.deps/-main                             - <built-in>
clojure.core/apply                              - <built-in>
babashka.impl.deps/add-deps/fn--26653/fn--26654 - <built-in>
babashka.impl.deps/add-deps/fn--26653           - <built-in>
babashka.impl.deps/add-deps                     - <built-in>
user                                            - /nix/store/20qysba82pndzkaa1k91nblar4c8wm11-neil-0.1.36/bin/.neil-wrapped:8:1
```
