From: "yamashitax" <yamashitax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: fix runtime error on darwin
Date: Sat, 15 Apr 2023 22:10:28 +0000
Message-ID: <226334.c1509988183@nixpkgs.nixlore.dev>
In-Reply-To: <226334@nixpkgs.nixlore.dev>
References: <226334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226334#issuecomment-1509988183
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package build on aarch64-darwin
- [x] executables tested on aarch64-darwin
- [x] all depending packages build

##### Possible improvements

Running Ladybird works fine. When going to `https://duckduckgo.com` [the app crashes](https://gist.github.com/yamashitax/d04deb0a53a7e91490b667a93101f4e6).

Terminal output from running ladybird:
```
[nix-shell:~/.cache/nixpkgs-review/pr-226334]$ ladybird 
ResourceLoader: Starting load of: "http://duckduckgo.com/"
ResourceLoader: Starting load of: "http://duckduckgo.com/favicon.ico"
ResourceLoader: Finished load of: "http://duckduckgo.com/", Duration: 231ms
ResourceLoader: Starting load of: "https://duckduckgo.com/"
ResourceLoader: Starting load of: "https://duckduckgo.com/favicon.ico"
ResourceLoader: Finished load of: "http://duckduckgo.com/favicon.ico", Duration: 2008ms
ResourceLoader: Finished load of: "https://duckduckgo.com/", Duration: 2338ms
ResourceLoader: Starting load of: "https://duckduckgo.com/s2139.css"
ResourceLoader: Starting load of: "https://duckduckgo.com/o2139.css"
ResourceLoader: Starting load of: "https://duckduckgo.com/font/ProximaNova-Reg-webfont.woff2"
ResourceLoader: Starting load of: "https://duckduckgo.com/font/ProximaNova-Sbold-webfont.woff2"
ResourceLoader: Starting load of: "https://duckduckgo.com/font/ProximaNova-ExtraBold-webfont.woff2"
ResourceLoader: Starting load of: "https://duckduckgo.com/favicon.ico"
ResourceLoader: Starting load of: "https://duckduckgo.com/tl5.js"
ResourceLoader: Finished load of: "https://duckduckgo.com/favicon.ico", Duration: 590ms
ResourceLoader: Finished load of: "https://duckduckgo.com/o2139.css", Duration: 106ms
ResourceLoader: Starting load of: "https://duckduckgo.com/font/ProximaNova-ExtraBold-webfont.woff"
ResourceLoader: Finished load of: "https://duckduckgo.com/s2139.css", Duration: 316ms
ResourceLoader: Finished load of: "https://duckduckgo.com/font/ProximaNova-Reg-webfont.woff2", Duration: 415ms
ResourceLoader: Finished load of: "https://duckduckgo.com/font/ProximaNova-ExtraBold-webfont.woff2", Duration: 413ms
ResourceLoader: Finished load of: "https://duckduckgo.com/favicon.ico", Duration: 412ms
ResourceLoader: Finished load of: "https://duckduckgo.com/tl5.js", Duration: 404ms
ResourceLoader: Starting load of: "https://duckduckgo.com/b183.js"
ResourceLoader: Finished load of: "https://duckduckgo.com/font/ProximaNova-Sbold-webfont.woff2", Duration: 425ms
ResourceLoader: Finished load of: "https://duckduckgo.com/font/ProximaNova-ExtraBold-webfont.woff", Duration: 413ms
ResourceLoader: Finished load of: "https://duckduckgo.com/b183.js", Duration: 142ms
VERIFICATION FAILED: _temporary_result.error().code() == ENOMEM
/tmp/nix-build-ladybird-unstable-2023-01-17.drv-0/source/Userland/Libraries/LibJS/Runtime/StringPrototype.cpp:970
WebContent process crashed!
```

##### Comments

Result of `nixpkgs-review`

```
➜ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 226334"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/226334/head:refs/nixpkgs-review/1
remote: Enumerating objects: 2167, done.
remote: Counting objects: 100% (1214/1214), done.
remote: Compressing objects: 100% (64/64), done.
remote: Total 2167 (delta 1179), reused 1164 (delta 1150), pack-reused 953
Receiving objects: 100% (2167/2167), 2.50 MiB | 2.77 MiB/s, done.
Resolving deltas: 100% (1530/1530), completed with 442 local objects.
From https://github.com/NixOS/nixpkgs
   6a3f91e944d..97e02c975d1  master                -> refs/nixpkgs-review/0
 + 28b1a03e236...c754d9dd3a0 refs/pull/226334/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/yamashita/.cache/nixpkgs-review/pr-226334/nixpkgs 97e02c975d1e3161f77fa68125b7a3d8d1d97a01
Preparing worktree (detached HEAD 97e02c975d1)
Updating files: 100% (34526/34526), done.
HEAD is now at 97e02c975d1 Merge pull request #226271 from teutat3s/electron-updates-init-24
$ git merge --no-commit --no-ff c754d9dd3a0d0755b0bb76339f6658c89d62b654
Automatic merge went well; stopped before committing as requested
$ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation -f /Users/yamashita/.cache/nixpkgs-review/pr-226334/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/226334

1 package built:
ladybird

$ /nix/store/cdp41mfxwl70922ffs1zrnn1lfp8lrag-nix-2.13.3/bin/nix-shell /Users/yamashita/.cache/nixpkgs-review/pr-226334/shell.nix
```
