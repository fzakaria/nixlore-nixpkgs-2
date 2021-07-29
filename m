From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crystal broken on darwin/macOS (not just 0.32.x)
Date: Thu, 29 Jul 2021 20:15:39 +0000
Message-ID: <131268.c889428829@nixpkgs.nixlore.dev>
In-Reply-To: <131268@nixpkgs.nixlore.dev>
References: <131268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131268#issuecomment-889428829
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified I'm on latest commit. Checkout call is included in the spew below.

Looks like 35 fails but 36 succeeds. 1.0 still looks good. I assume those other packages listed (`mint`, `oq`, `shards_0_11`) are not using 1.0 (yet). Of note, `shards` is working too :)

Thanks for iterating on this with me! Sorry it takes a while. My machine isn't doing much other than this and it takes a little almost 2 hours. I'm happy to test further though.
``` sh
$ gh pr checkout 131808 -f
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (7/7), done.
remote: Compressing objects: 100% (7/7), done.
remote: Total 7 (delta 0), reused 7 (delta 0), pack-reused 0
Unpacking objects: 100% (7/7), 11.18 KiB | 763.00 KiB/s, done.
From github.com:NixOS/nixpkgs
 * branch                    refs/pull/131808/head -> FETCH_HEAD
HEAD is now at 94cf85db5ac c

$ nixpkgs-review pr 131808          
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/131808/head:refs/nixpkgs-review/1
remote: Enumerating objects: 84, done.
remote: Counting objects: 100% (60/60), done.
remote: Compressing objects: 100% (5/5), done.
remote: Total 84 (delta 55), reused 58 (delta 55), pack-reused 24
Unpacking objects: 100% (84/84), 3.51 MiB | 3.92 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   9978f777fce..3936313b1f1  master                -> refs/nixpkgs-review/0
   a2c0d744f84..94cf85db5ac  refs/pull/131808/head -> refs/nixpkgs-review/1
$ git worktree add /Users/logan/.cache/nixpkgs-review/pr-131808-2/nixpkgs 3936313b1f13c198ee1ae56009db55fd6a87ab02
Preparing worktree (detached HEAD 3936313b1f1)
Updating files: 100% (27208/27208), done.
HEAD is now at 3936313b1f1 nixos/firewall: document log location
$ git merge --no-commit --no-ff 94cf85db5acbc5b0ddbca116879dd43470fb4f56
Automatic merge went well; stopped before committing as requested
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
warning: ignoring the user-specified setting 'system', because it is a restricted setting and you are not a trusted user
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/logan/.cache/nixpkgs-review/pr-131808-2/build.nix
warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
building '/nix/store/ifpfcykk5ksl0fkfrrvnjrkssl4qng82-crystal-0.34.0.drv'...
builder for '/nix/store/ifpfcykk5ksl0fkfrrvnjrkssl4qng82-crystal-0.34.0.drv' failed with exit code 2; last 10 log lines:
    Semantic: instance var doesn't infer type to be nilable if using self.class in call in assign
    Semantic: pointer allows using pointer with subclass
    Semantic: primitives types pointer of int
  
  Failures:
  
    1) Crystal::Command::FormatCommand formats stdin (bug + show-backtrace)
  
  Error running at_exit handler: Nil assertion failed
  make: *** [Makefile:89: compiler_spec] Error 1
building '/nix/store/z233pynm2vy59i8w2qdpxc3pn044jx7v-crystal-0.35.0-1-darwin-x86_64.tar.gz.drv'...
cannot build derivation '/nix/store/qmwscb3xyla6awyjhnc7jhyb8638s6aw-shards-0.11.1.drv': 1 dependencies couldn't be built
building '/nix/store/p1f1m8znhpn5r3nxbc1wr0brxgn0kjbx-crystal-0.36.1-1-darwin-x86_64.tar.gz.drv'...
building '/nix/store/lcxi16xnwa4cxnggs7nfzx8yhalr426v-crystal-binary-0.35.0.drv'...
building '/nix/store/ddjgznpvyfz64xxmqclhng7nfrlih34d-crystal-binary-0.36.1.drv'...
building '/nix/store/sgvn66abiz7wb79cbxmj9xlpgfz3f9aq-crystal-0.35.0.drv'...
builder for '/nix/store/sgvn66abiz7wb79cbxmj9xlpgfz3f9aq-crystal-0.35.0.drv' failed with exit code 2; last 10 log lines:
    Semantic: instance var doesn't infer type to be nilable if using self.class in call in assign
    Semantic: pointer allows using pointer with subclass
    Semantic: primitives types pointer of int
  
  Failures:
  
    1) Crystal::Command::FormatCommand formats stdin (bug + show-backtrace)
  
  Error running at_exit handler: Nil assertion failed
  make: *** [Makefile:92: compiler_spec] Error 1
building '/nix/store/ha7wgknabd1m5ddd2fhvl7hzpwqlksm3-crystal-0.36.1.drv'...
building '/nix/store/9v24ykzsfws0jhm8zjpasrv2ahfmcbsv-shards-0.14.1.drv'...
building '/nix/store/xh530xzb6k4qry53nj5asmifmcylsx55-ameba-0.14.3.drv'...
building '/nix/store/wsdnslszn4ai9ys395x27pc2qijp5q8v-crystal2nix-0.1.1.drv'...
building '/nix/store/nmgns3aamm4pqaq96phack7317z8wqq9-icr-unstable-2021-03-14.drv'...
building '/nix/store/ad6gjgs6sjj7g2kldnddl9qann1dj0h4-mint-0.14.0.drv'...
builder for '/nix/store/ad6gjgs6sjj7g2kldnddl9qann1dj0h4-mint-0.14.0.drv' failed with exit code 126; last 10 log lines:
    init            # Initializes a new project
    install         # Installs dependencies
    lint            # Lints the project for syntax and type errors
    loc             # Counts Lines of Code
    ls              # Language Server
    sandbox-server  # Server for compiling sandbox applications
    start           # Starts the development server
    test            # Runs the tests
    version         # Shows version
  /nix/store/3yq0m0kprzf172ljfwdl6sidvf6v6j9i-stdenv-darwin/setup: line 1323: /nix/store/s1f83gkvqi3yf1ffvvn4dx6aybjix8dx-mint-0.14.0/bin/mint.dwarf: cannot execute binary file: Exec format error
building '/nix/store/m89mp37yg5lipm38rbq1s5lf17sl20dg-oq-1.2.0.drv'...
builder for '/nix/store/m89mp37yg5lipm38rbq1s5lf17sl20dg-oq-1.2.0.drv' failed with exit code 126; last 10 log lines:
    --rawfile a f    set variable $a to a string consisting of the contents of <f>;
    --args           remaining arguments are string arguments, not files;
    --jsonargs       remaining arguments are JSON arguments, not files;
    --               terminates argument processing;
  
  Named arguments are also available as $ARGS.named[], while
  positional arguments are available as $ARGS.positional[].
  
  See the manpage for more options.
  /nix/store/3yq0m0kprzf172ljfwdl6sidvf6v6j9i-stdenv-darwin/setup: line 1323: /nix/store/kmbnj1mxv92dscdzihrz42ysgn8v062d-oq-1.2.0/bin/oq.dwarf: cannot execute binary file: Exec format error
building '/nix/store/1za9wmp00lkz903dpiy4dmg0y1aaf4kn-scry-0.9.1.drv'...
cannot build derivation '/nix/store/dl64a03dxsvss2zncpjdi4qddzs1vwsw-review-shell.drv': 5 dependencies couldn't be built
error: build of '/nix/store/dl64a03dxsvss2zncpjdi4qddzs1vwsw-review-shell.drv' failed

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/131808

1 package marked as broken and skipped:
thicket

5 packages failed to build:
crystal_0_34 crystal_0_35 mint oq shards_0_11

8 packages built:
ameba crystal crystal2nix crystal_0_36 icr lucky-cli scry shards

warning: ignoring the user-specified setting 'experimental-features', because it is a restricted setting and you are not a trusted user
$ nix-shell /Users/logan/.cache/nixpkgs-review/pr-131808-2/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-131808-2]
```
