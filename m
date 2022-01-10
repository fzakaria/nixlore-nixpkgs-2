From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: 2021.11.02 -> 2022.01.03
Date: Mon, 10 Jan 2022 14:09:07 +0000
Message-ID: <153770.c1008907482@nixpkgs.nixlore.dev>
In-Reply-To: <153770@nixpkgs.nixlore.dev>
References: <153770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153770#issuecomment-1008907482
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**EDIT**: Actually, there's still classpath issues in here too. Still working on it!

----

I've been unable to figure out the path issue within the check phase. An alternative possibility is what I pushed up -- using `passthru.tests` to just deal with it in its own environment. @thiagokokada I know that the last thing you want to do is add `passthru.tests` to more random stuff, but I'm not sure how else to get this solved!

@ericdallo I should note that there's still two failures I'm not quite sure how to address:

```
FAIL in (initialize) (/private/tmp/nix-build-clojure-lsp-test.drv-0/tmp.YHgoMIfysy/clojure-lsp/integration-test/integration/initialize_test.clj:10)
initialize request with default config
Actual:

{:capabilities {:workspaceSymbolProvider true, :documentFormattingProvider true, :documentRangeFormattingProvider true, :referencesProvider true, :linkedEditingRangeProvider true, :callHierarchyProvider true, :renameProvider {:prepareProvider true}, :executeCommandProvider {:commands ["add-missing-libspec" "add-import-to-namespace" "cycle-privacy" "create-test" "change-coll" "thread-last-all" "unwind-all" "move-to-let" "clean-ns" "suppress-diagnostic" "thread-last" "introduce-let" "sort-map" "unwind-thread" "thread-first-all" "thread-first" "inline-symbol" "extract-function" "cycle-coll" "expand-let" "create-function"]}, :signatureHelpProvider {:triggerCharacters []}, :experimental {:testTree true, :cursorInfo true, :serverInfo true, :clojuredocs true}, :codeActionProvider {:codeActionKinds ["quickfix" "refactor" "refactor.extract" "refactor.inline" "refactor.rewrite" "source" "source.organizeImports"], :resolveProvider true}, :hoverProvider true, :semanticTokensProvider {:legend {:tokenTypes ["namespace" "type" "function" "macro" "keyword" "class" "variable" "method" "event"], :tokenModifiers ["definition" "defaultLibrary"]}, :range true, :full true}, :codeLensProvider {:resolveProvider true}, :textDocumentSync {:openClose true, :change 1, :save {:includeText true}}, :completionProvider {:resolveProvider true, :triggerCharacters [":" "/"]}, :documentSymbolProvider true, :definitionProvider true, :documentHighlightProvider true}}
Expected:

{:capabilities {:workspaceSymbolProvider true, :documentFormattingProvider true, :documentRangeFormattingProvider true, :referencesProvider true, :linkedEditingRangeProvider true, :callHierarchyProvider true, :renameProvider {:prepareProvider true}, :executeCommandProvider {:commands ["add-missing-libspec" "add-import-to-namespace" "cycle-privacy" "create-test" "change-coll" "thread-last-all" "unwind-all" "move-to-let" "clean-ns" "suppress-diagnostic" "thread-last" "resolve-macro-as" "introduce-let" "add-missing-import" "sort-map" "unwind-thread" "thread-first-all" "thread-first" "inline-symbol" "extract-function" "cycle-coll" "expand-let" "create-function" "add-require-suggestion"]}, :signatureHelpProvider {:triggerCharacters []}, :experimental {:testTree true, :cursorInfo true, :serverInfo true, :clojuredocs true}, :codeActionProvider {:codeActionKinds ["quickfix" "refactor" "refactor.extract" "refactor.inline" "refactor.rewrite" "source" "source.organizeImports"], :resolveProvider true}, :hoverProvider true, :semanticTokensProvider {:legend {:tokenTypes ["namespace" "type" "function" "macro" "keyword" "class" "variable" "method" "event"], :tokenModifiers ["definition" "defaultLibrary"]}, :range true, :full true}, :codeLensProvider {:resolveProvider true}, :textDocumentSync {:openClose true, :change 1, :save {:includeText true}}, :completionProvider {:resolveProvider true, :triggerCharacters [":" "/"]}, :documentSymbolProvider true, :definitionProvider true, :documentHighlightProvider true}}
expected: (= expected (some-> actual (select-keys (keys expected))))
  actual: (not (= {:capabilities {:workspaceSymbolProvider true, :documentFormattingProvider true, :documentRangeFormattingProvider true, :referencesProvider true, :linkedEditingRangeProvider true, :callHierarchyProvider true, :renameProvider {:prepareProvider true}, :executeCommandProvider {:commands ["add-missing-libspec" "add-import-to-namespace" "cycle-privacy" "create-test" "change-coll" "thread-last-all" "unwind-all" "move-to-let" "clean-ns" "suppress-diagnostic" "thread-last" "resolve-macro-as" "introduce-let" "add-missing-import" "sort-map" "unwind-thread" "thread-first-all" "thread-first" "inline-symbol" "extract-function" "cycle-coll" "expand-let" "create-function" "add-require-suggestion"]}, :signatureHelpProvider {:triggerCharacters []}, :experimental {:testTree true, :cursorInfo true, :serverInfo true, :clojuredocs true}, :codeActionProvider {:codeActionKinds ["quickfix" "refactor" "refactor.extract" "refactor.inline" "refactor.rewrite" "source" "source.organizeImports"], :resolveProvider true}, :hoverProvider true, :semanticTokensProvider {:legend {:tokenTypes ["namespace" "type" "function" "macro" "keyword" "class" "variable" "method" "event"], :tokenModifiers ["definition" "defaultLibrary"]}, :range true, :full true}, :codeLensProvider {:resolveProvider true}, :textDocumentSync {:openClose true, :change 1, :save {:includeText true}}, :completionProvider {:resolveProvider true, :triggerCharacters [":" "/"]}, :documentSymbolProvider true, :definitionProvider true, :documentHighlightProvider true}} {:capabilities {:workspaceSymbolProvider true, :documentFormattingProvider true, :documentRangeFormattingProvider true, :referencesProvider true, :linkedEditingRangeProvider true, :callHierarchyProvider true, :renameProvider {:prepareProvider true}, :executeCommandProvider {:commands ["add-missing-libspec" "add-import-to-namespace" "cycle-privacy" "create-test" "change-coll" "thread-last-all" "unwind-all" "move-to-let" "clean-ns" "suppress-diagnostic" "thread-last" "introduce-let" "sort-map" "unwind-thread" "thread-first-all" "thread-first" "inline-symbol" "extract-function" "cycle-coll" "expand-let" "create-function"]}, :signatureHelpProvider {:triggerCharacters []}, :experimental {:testTree true, :cursorInfo true, :serverInfo true, :clojuredocs true}, :codeActionProvider {:codeActionKinds ["quickfix" "refactor" "refactor.extract" "refactor.inline" "refactor.rewrite" "source" "source.organizeImports"], :resolveProvider true}, :hoverProvider true, :semanticTokensProvider {:legend {:tokenTypes ["namespace" "type" "function" "macro" "keyword" "class" "variable" "method" "event"], :tokenModifiers ["definition" "defaultLibrary"]}, :range true, :full true}, :codeLensProvider {:resolveProvider true}, :textDocumentSync {:openClose true, :change 1, :save {:includeText true}}, :completionProvider {:resolveProvider true, :triggerCharacters [":" "/"]}, :documentSymbolProvider true, :definitionProvider true, :documentHighlightProvider true}}))
```

```
FAIL in (stubs-generation) (/private/tmp/nix-build-clojure-lsp-test.drv-0/tmp.YHgoMIfysy/clojure-lsp/integration-test/integration/stubs_test.clj:10)
After stub generation we find datomic.api analysis and diagnostics.
Expected 1 results, but got: 0 
--
[]
--
expected: (clojure.core/= (clojure.core/count maps__150__auto__) (clojure.core/count res__151__auto__))
  actual: (not (clojure.core/= 1 0))
```
