From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luarocks-nix: bump
Date: Wed, 30 Mar 2022 19:30:39 +0000
Message-ID: <166162.c1083543205@nixpkgs.nixlore.dev>
In-Reply-To: <166162@nixpkgs.nixlore.dev>
References: <166162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166162#issuecomment-1083543205
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just checked with and without your commits, the functional tests start which is what I wanted to make sure.
```
$ nix develop ./contrib --override-input nixpkgs /home/teto/nixpkgs2
$ rm -rf build/ && cmakeConfigurePhase
$ buildPhase

(ins)❯ make runtime
[  0%] Built target nvim_runtime_deps
[  0%] Built target update_version_stamp
Consolidate compiler generated dependencies of target nvim
[100%] Built target nvim
[100%] Generating syntax/vim/generated.vim
[100%] Generating doc/tags
[100%] Generating pack/dist/opt/matchit/doc/tags
[100%] Generating pack/dist/opt/vimball/doc/tags
[100%] Built target runtime
neovim/build on  treesitter-show-ft via △ v3.22.2 via ❄️  IMPURE (neovim-unwrapped-master) took 4s 
(ins)➜ make functionaltest
Consolidate compiler generated dependencies of target streams-test
[  0%] Built target streams-test
[  0%] Built target update_version_stamp
[100%] Built target nvim
Consolidate compiler generated dependencies of target tty-test
[100%] Built target tty-test
Consolidate compiler generated dependencies of target shell-test
[100%] Built target shell-test
Consolidate compiler generated dependencies of target printargs-test
[100%] Built target printargs-test
Consolidate compiler generated dependencies of target printenv-test
[100%] Built target printenv-test
[----------] Global test environment setup.
[----------] Running tests from test/functional/api/autocmd_spec.lua
[ RUN      ] autocmd api nvim_create_autocmd does not allow "command" and "callback" in the same autocmd: 14.76 ms OK
[ RUN      ] autocmd api nvim_create_autocmd doesnt leak when you use ++once: 14.48 ms OK
[ RUN      ] autocmd api nvim_create_autocmd allows passing buffer by key: 16.43 ms OK
[ RUN      ] autocmd api nvim_create_autocmd does not allow passing buffer and patterns: 13.49 ms OK
[ RUN      ] autocmd api nvim_create_autocmd does not allow passing invalid buffers: 13.86 ms OK
[ RUN      ] autocmd api nvim_create_autocmd errors on non-functions for cb: 13.44 ms OK
[ RUN      ] autocmd api nvim_create_autocmd allow passing pattern and <buffer> in same pattern: 13.29 ms OK

then some of them fail but we dont care
```
As far as I am concerned it's ok to merge. If a darwin user could confirm it works, we could merge.
