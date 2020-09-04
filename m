From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox "restart required"; "Sorry. We just need to do one small thing to keep going."
Date: Fri, 04 Sep 2020 13:30:29 +0000
Message-ID: <96708.c687146730@nixpkgs.nixlore.dev>
In-Reply-To: <96708@nixpkgs.nixlore.dev>
References: <96708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96708#issuecomment-687146730
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. Ok that's somewhat clearer to me. You might as well link the code if you found it?
Why are headless processes even trying to open the display? and why is it failing?
Or is it that the individual processes try to render directly to the parent window instead of unnecessarily passing stuff around? It doesn't really matter though I guess, question is what's breaking it.

(I wrote the following before I properly understood what you said, so it's just some extra info now: 
Everything I have running is from the same derivation, and has the same "parent build id" flag, per `ps`;

```
17173 /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox -contentproc -parentBuildID 20200820003804 -prefsLen 10067 -prefMapSize 228090 -appdir /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/browser 28219 rdd
20134 grep firefox
28023 /nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/bash /etc/profiles/per-user/paprika/bin/rl-firefox
28218 /nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23/bin/bash /etc/profiles/per-user/paprika/bin/rl-firefox_
28219 /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/bin/.firefox-wrapped
28712 /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox -contentproc -childID 1 -isForBrowser -prefsLen 1 -prefMapSize 228090 -parentBuildID 20200820003804 -appdir /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/browser 28219 tab
28839 /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox -contentproc -childID 2 -isForBrowser -prefsLen 262 -prefMapSize 228090 -parentBuildID 20200820003804 -appdir /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/browser 28219 tab
28855 /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox -contentproc -childID 3 -isForBrowser -prefsLen 262 -prefMapSize 228090 -parentBuildID 20200820003804 -appdir /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/browser 28219 tab
28876 /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox -contentproc -childID 4 -isForBrowser -prefsLen 262 -prefMapSize 228090 -parentBuildID 20200820003804 -appdir /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/browser 28219 tab
28897 /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox -contentproc -childID 5 -isForBrowser -prefsLen 262 -prefMapSize 228090 -parentBuildID 20200820003804 -appdir /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/browser 28219 tab
28918 /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox -contentproc -childID 6 -isForBrowser -prefsLen 262 -prefMapSize 228090 -parentBuildID 20200820003804 -appdir /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/browser 28219 tab
28939 /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox -contentproc -childID 7 -isForBrowser -prefsLen 262 -prefMapSize 228090 -parentBuildID 20200820003804 -appdir /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/browser 28219 tab
28966 /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox -contentproc -childID 8 -isForBrowser -prefsLen 262 -prefMapSize 228090 -parentBuildID 20200820003804 -appdir /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/browser 28219 tab
29051 /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox -contentproc -childID 9 -isForBrowser -prefsLen 262 -prefMapSize 228090 -parentBuildID 20200820003804 -appdir /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/browser 28219 tab
29890 /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/firefox -contentproc -childID 10 -isForBrowser -prefsLen 6591 -prefMapSize 228090 -parentBuildID 20200820003804 -appdir /nix/store/2xhs6qbip2j1sdhqpl0iaw11r4jfl32d-firefox-unwrapped-79.0/lib/firefox/browser 28219 tab

```

Someone told me the only way they have been able to fix this issue is with a machine restart, so it can't be a matter of the running firefox processes? I.e. the issue must be with the communication? This would also fit with the fact that my tor is also broken.)
