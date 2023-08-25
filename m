From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.ninja-python: replace with a stub implementation
Date: Fri, 25 Aug 2023 15:48:02 +0000
Message-ID: <246963.c1693568678@nixpkgs.nixlore.dev>
In-Reply-To: <246963@nixpkgs.nixlore.dev>
References: <246963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246963#issuecomment-1693568678
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey sorry for the lack of details; the direct failure is always from `flit-core`; I was not building `nixops` myself but actually `gimp` with python2, and observe almost identical errors; [build log](https://github.com/bryango/nixpkgs-config/actions/runs/5971762400/job/16201291689) excerpt:
```
error: builder for '/nix/store/1px104l2nbjb0v88fzcqdk21w2l0k1cq-python2.7-flit-core-3.9.0.drv' failed with exit code 2;
       last 10 log lines:
       >     backend=self.pep517_backend,
       >   File "/nix/store/vm2917jk0jsbanpkl9z74fflz1achliq-python2.7-pip-20.3.4/lib/python2.7/site-packages/pip/_internal/operations/build/metadata.py", line 35, in generate_metadata
       >     metadata_dir
       >   File "/nix/store/vm2917jk0jsbanpkl9z74fflz1achliq-python2.7-pip-20.3.4/lib/python2.7/site-packages/pip/_vendor/pep517/wrappers.py", line 196, in prepare_metadata_for_build_wheel
       >     '_allow_fallback': _allow_fallback,
       >   File "/nix/store/vm2917jk0jsbanpkl9z74fflz1achliq-python2.7-pip-20.3.4/lib/python2.7/site-packages/pip/_vendor/pep517/wrappers.py", line 284, in _call_hook
       >     raise BackendUnavailable(data.get('traceback', ''))
       > BackendUnavailable
       > Removed file:///build/source/flit_core from build tracker '/build/pip-req-tracker-M2uOIa'
       > Removed build tracker: '/build/pip-req-tracker-M2uOIa'
       For full logs, run 'nix log /nix/store/1px104l2nbjb0v88fzcqdk21w2l0k1cq-python2.7-flit-core-3.9.0.drv'.
error: 1 dependencies of derivation '/nix/store/xc2v165ls7kpp1ghds77qr9jirikalf0-python2.7-ninja-1.11.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6pzzyhf0q3hi8im0pbq2l9mzvc05x9n5-python2.7-pycairo-1.18.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w7c5pp51sax64b9b8j8xd9272l8z73pl-python-2.7.18.6-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cci2flclhx9fw9zb3afdkg5j4r1b78zj-gimp-2.10.34.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n0kvgsdzjm4p1x0ll7is5ax84rnqhicr-user-drv-overlays.drv' failed to build
```
However, the commit history of `flit-core` is [rather benign](https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/python-modules/flit-core/default.nix) (only some tests get removed), and I cannot figure out why it failed; after traversing the dependency tree it seems to me that this commit is the only major change that might contribute to the failure. I am no expert in python though; so this might be wrong...
