From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix nixUnstable cross compilation
Date: Tue, 29 Dec 2020 23:05:40 +0000
Message-ID: <107909.c752270727@nixpkgs.nixlore.dev>
In-Reply-To: <107909@nixpkgs.nixlore.dev>
References: <107909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107909#issuecomment-752270727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107909` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- hydra-unstable

  6 packages built:

- disnix
- disnixos
- dydisnix
- nix-update
- nixFlakes (nixUnstable)
- nixpkgs-review

hydra-unstable
```
                 from /nix/store/w3lgsr3mnz7pnk458a08w2skraybfa94-nix-2.4pre20201228_abbf9df-dev/include/nix/eval.hh:3,
                 from hydra-eval-jobs.cc:7:
/nix/store/w3lgsr3mnz7pnk458a08w2skraybfa94-nix-2.4pre20201228_abbf9df-dev/include/nix/value.hh:189:22: note: declared here
  189 |     inline ValueType type() const
      |                      ^~~~
hydra-eval-jobs.cc: In function 'void worker(nix::EvalState&, nix::Bindings&, nix::AutoCloseFD&, nix::AutoCloseFD&)':
hydra-eval-jobs.cc:204:37: error: invalid use of non-static member function 'nix::ValueType nix::Value::type() const'
  204 |                         if (v->type == tString)
      |                             ~~~~~~~~^~~~~~~~~~
In file included from /nix/store/w3lgsr3mnz7pnk458a08w2skraybfa94-nix-2.4pre20201228_abbf9df-dev/include/nix/nixexpr.hh:3,
                 from /nix/store/w3lgsr3mnz7pnk458a08w2skraybfa94-nix-2.4pre20201228_abbf9df-dev/include/nix/attr-set.hh:3,
                 from /nix/store/w3lgsr3mnz7pnk458a08w2skraybfa94-nix-2.4pre20201228_abbf9df-dev/include/nix/eval.hh:3,
                 from hydra-eval-jobs.cc:7:
/nix/store/w3lgsr3mnz7pnk458a08w2skraybfa94-nix-2.4pre20201228_abbf9df-dev/include/nix/value.hh:189:22: note: declared here
  189 |     inline ValueType type() const
      |                      ^~~~
hydra-eval-jobs.cc:227:30: error: invalid use of non-static member function 'nix::ValueType nix::Value::type() const'
  227 |             else if (v->type == tAttrs) {
      |                      ~~~~~~~~^~~~~~~~~
In file included from /nix/store/w3lgsr3mnz7pnk458a08w2skraybfa94-nix-2.4pre20201228_abbf9df-dev/include/nix/nixexpr.hh:3,
                 from /nix/store/w3lgsr3mnz7pnk458a08w2skraybfa94-nix-2.4pre20201228_abbf9df-dev/include/nix/attr-set.hh:3,
                 from /nix/store/w3lgsr3mnz7pnk458a08w2skraybfa94-nix-2.4pre20201228_abbf9df-dev/include/nix/eval.hh:3,
                 from hydra-eval-jobs.cc:7:
/nix/store/w3lgsr3mnz7pnk458a08w2skraybfa94-nix-2.4pre20201228_abbf9df-dev/include/nix/value.hh:189:22: note: declared here
  189 |     inline ValueType type() const
      |                      ^~~~
hydra-eval-jobs.cc:241:30: error: invalid use of non-static member function 'nix::ValueType nix::Value::type() const'
  241 |             else if (v->type == tNull)
      |                      ~~~~~~~~^~~~~~~~
In file included from /nix/store/w3lgsr3mnz7pnk458a08w2skraybfa94-nix-2.4pre20201228_abbf9df-dev/include/nix/nixexpr.hh:3,
                 from /nix/store/w3lgsr3mnz7pnk458a08w2skraybfa94-nix-2.4pre20201228_abbf9df-dev/include/nix/attr-set.hh:3,
                 from /nix/store/w3lgsr3mnz7pnk458a08w2skraybfa94-nix-2.4pre20201228_abbf9df-dev/include/nix/eval.hh:3,
                 from hydra-eval-jobs.cc:7:
/nix/store/w3lgsr3mnz7pnk458a08w2skraybfa94-nix-2.4pre20201228_abbf9df-dev/include/nix/value.hh:189:22: note: declared here
  189 |     inline ValueType type() const
      |                      ^~~~
make[3]: *** [Makefile:440: hydra_eval_jobs-hydra-eval-jobs.o] Error 1
make[3]: Leaving directory '/build/source/src/hydra-eval-jobs'
make[2]: *** [Makefile:360: all-recursive] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:416: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:346: all] Error 2
```
