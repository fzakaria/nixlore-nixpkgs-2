From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Sun, 01 Oct 2023 14:13:51 +0000
Message-ID: <257473.c1742095105@nixpkgs.nixlore.dev>
In-Reply-To: <257473@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#issuecomment-1742095105
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jlesquembre, thanks for your feedback which I have now addressed as follows:

> * Could you format the `clojure.nix` file with nixpkgs-fmt?

TIL & done!

> * I think we should rename `clojure.nix` to `babashka-clojure.nix`, `babashka-clojure-tools.nix` or something similar, to make even clearer why we override clojure. Also, a comment about it and a link to https://github.com/borkdude/deps.clj#deps_clj_tools_version in `clojure.nix` or `wrapped.nix` would be nice.

I went to rename it to `clojure-tools.nix` instead, the directory already scopes it well enough to be babashka-specific IMHO. Also changed all references to "clojure" within the code to "clojure-tools" - while it expects a `clojure`-like derivation, it's really the tools we're interested in and since that's also the term used by babashka itself, I think that makes sense.

Instead of adding comments to `clojure.nix` and `wrapped.nix`, I added a comment to `clojure-tools.nix` explaining its purpose. I think readers wondering what that thing is about will be able to find it there and that way it's not duplicated.

> * Could you rebase and force push? I don't think nixpkgs repo has enabled the "squash and merge" feature.

Done that, too!

However, there's more: 

* Remember how I originally extracted `DEPS_CLJ_RELEASED_VERSION` from the standalone jar to determine the Clojure tools version? Well, I had a quick chat with @borkdude about it and it turns out that that's *not* quite the right place to look for it. As the name suggests, it really is the version of [`deps.clj`](https://github.com/borkdude/deps.clj) which usually matches the version of the Clojure tools releases but not necessarily so. For example, for the very recently released version 1.3.185, the old command yields:
  ```
  $ curl -fsL "https://github.com/babashka/babashka/releases/download/v1.3.185/babashka-1.3.185-standalone.jar" | bsdtar -qxOf - DEPS_CLJ_RELEASED_VERSION
  1.11.1.1403
  ```
  But if you look at [the bump of `deps.clj`](https://github.com/babashka/babashka/commit/5cab060bbba8e0648e8f88d4cf4a36b35b0cd2cf)  included in that release, you'll notice that the changelog entry mentions "Catch up with CLI `1.11.1.1413`" (which is what prompted my investigation). 

  Instead, the correct place to get the version from is [this definition](https://github.com/borkdude/deps.clj/blob/cc9ddf48625dbc29943a3f3fa4b9c54e19622eec/src/borkdude/deps.clj#L17-L19). Luckily, that file is also included in source form in the jar, so I changed to update script to extract that instead and parse it using babashka itself. That means I had to wrap the whole derivation in a `let ...` to be able to do that, so diff now best viewed with whitespace ignored.
* While working on the aforementioned change, I noticed that the error handling in the update script didn't quite behave as I thought it would: Even when the version extraction code failed, it would proceed to run `update-source-version babashka.clojure-tools ...` with an empty version string. After some headscratching I remembered that command substitutions such as `$(...)` don't inherit the parent shell's options, crucially `set -e`, so it would happily march on as if nothing happened. After some digging I found `shopt -s inherit_errexit` which *does* make it inherit that option. However, it still didn't seem to behave any different. Puzzled, I trawled through the web for help and ended up [here](https://mywiki.wooledge.org/BashFAQ/105#line-204): 
  >  Another pitfall associated with `set -e` occurs when you use commands that look like assignments but aren't, such as `export`, `declare`, `typeset` or `local`.
  > [...]
  > [The exit status of the command substituion] won't trigger the `set -e` because the exit status of `local` masks it (the assignment to the variable succeeds, so `local` returns status 0).
  
  While not mentioned here, it appears that this also applies to `readonly` :grimacing: Not sure why it was used here in the first place but it doesn't seem to be overly important so I decided to just rip it out and voilà, errors now terminate the script even when something goes wrong in these command substitutions :sweat_drops: 
  
  Maybe we should just rewrite the whole update script in babashka :smile: 

Anyway, hope this all makes sense. I'm afraid another careful review is necessary now, though :pray:
