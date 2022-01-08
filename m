From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: 2021.11.02 -> 2022.01.03
Date: Sat, 08 Jan 2022 19:59:45 +0000
Message-ID: <153770.c1008128560@nixpkgs.nixlore.dev>
In-Reply-To: <153770@nixpkgs.nixlore.dev>
References: <153770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153770#issuecomment-1008128560
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericdallo Quick question as I work through this -- is `clojure-lsp` what's calling the classpath lookup via `clojure -A:dev:test -Spath`, or is it `bb`?  

Where I've gotten so far: 
- Setting `DEPS_CLJ_TOOLS_DIR` and `DEPS_CLJ_TOOLS_VERSION` to the derivation's location, and `GITLIBS` and `CLJ_CACHE` to a local dir seems to help load up clojure correctly.
- From there, if I patch in `:mvn/local-repo` to `deps/bb.edn` I can then run `clojure -A:... -Spath` to export out a new classpath, which I might be able to then inject in whatever is otherwise failing. 

I've been trying various `CLASSPATH` or `BABASHKA_CLASSPATH` or injecting it into what babashka is calling etc, but it doesn't seem to help. If it's `clojure-lsp` that's having the failure, then perhaps I should try some variant of `makeWrapper` around a test version of the built `lsp` to see if that helps pass the check test?
