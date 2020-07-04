From: "ludovicc" <ludovicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubebox: init at 0.8.0
Date: Sat, 04 Jul 2020 21:46:31 +0000
Message-ID: <92243.c653816071@nixpkgs.nixlore.dev>
In-Reply-To: <92243@nixpkgs.nixlore.dev>
References: <92243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92243#issuecomment-653816071
X-GitHub-Login: ludovicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [ ] package build on Darwin 19.05
- [ ] executables tested on Darwin
- [ ] all depending packages build

##### Possible improvements

Package failed to install on MacOS Darwin.

##### Comments

Logs from nixpkgs-review:

`nix-shell -p nixpkgs-review --run "nixpkgs-review pr 92243"`

```
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/92243/head:refs/nixpkgs-review/1
remote: Enumerating objects: 41, done.
remote: Counting objects: 100% (34/34), done.
remote: Compressing objects: 100% (2/2), done.
remote: Total 17 (delta 14), reused 17 (delta 14), pack-reused 0
Unpacking objects: 100% (17/17), 41.10 KiB | 443.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   c4264d0f3a2..67a1c36929c  master               -> refs/nixpkgs-review/0
 + 883fdec768b...c8f6307c5e5 refs/pull/92243/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/lclaude/.cache/nixpkgs-review/pr-92243/nixpkgs 67a1c36929cbbca7eab50469d4689cdde9cc153d
Preparing worktree (detached HEAD 67a1c36929c)
Updating files: 100% (22032/22032), done.
HEAD is now at 67a1c36929c cargo-watch: 7.4.1 -> 7.5.0
$ git merge --no-commit c8f6307c5e56e6c7535cc51bfa604d50140c82ec
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /Users/lclaude/.cache/nixpkgs-review/pr-92243/build.nix
builder for '/nix/store/i70ffwgy44lmnfqcd8y6wqv1pfzpc8mh-racerd-unstable-2019-09-02.drv' failed with exit code 101; last 10 log lines:
     |                                                           ^^

  error: aborting due to 3 previous errors

  For more information about this error, try `rustc --explain E0061`.
  error: could not compile `rustc-ap-rustc_data_structures`.

  To learn more, run the command again with --verbose.
  warning: build failed, waiting for other jobs to finish...
  error: build failed
builder for '/nix/store/qbw3rlpjpa2fkk5kc2j517g1hd1gjgkp-lumo-1.10.1.drv' failed with exit code 1; last 10 log lines:
  ../deps/gtest/src/gtest.cc:376:12: warning: missing field 'owner_' initializer [-Wmissing-field-initializers]
  GTEST_API_ GTEST_DEFINE_STATIC_MUTEX_(g_linked_ptr_mutex);
             ^
  ../deps/gtest/include/gtest/internal/gtest-port.h:1949:80: note: expanded from macro 'GTEST_DEFINE_STATIC_MUTEX_'
       ::testing::internal::MutexBase mutex = { PTHREAD_MUTEX_INITIALIZER, false }
                                                                                 ^
  1 warning generated.
  rm 59243553c65631185418c5a71855a7890aad3ea9.intermediate
  make: *** [Makefile:100: node] Error 2
  ....> ERROR: The release executable has not been generated. This indicates a failure in the build process. There is likely additional information above.
builder for '/nix/store/k85c6kgfl67hvs71xypz75g4hzykbv8v-meguca-unstable-2019-03-12.drv' failed with exit code 2; last 10 log lines:
  cp node_modules/dom4/build/dom4.js node_modules/core-js/client/core.min.js node_modules/core-js/client/core.min.js.map www/js/vendor
  cp: cannot stat 'node_modules/dom4/build/dom4.js': No such file or directory
  cp: cannot stat 'node_modules/core-js/client/core.min.js': No such file or directory
  cp: cannot stat 'node_modules/core-js/client/core.min.js.map': No such file or directory
  make: *** [Makefile:42: client_vendor] Error 1
  make: *** Waiting for unfinished jobs....
  go: github.com/ErikDubbelboer/gspt@v0.0.0-20190125194910-e68493906b83: Get "https://proxy.golang.org/github.com/%21erik%21dubbelboer/gspt/@v/v0.0.0-20190125194910-e68493906b83.mod": dial tcp: lookup proxy.golang.org: no such host
  go: github.com/ErikDubbelboer/gspt@v0.0.0-20190125194910-e68493906b83: Get "https://proxy.golang.org/github.com/%21erik%21dubbelboer/gspt/@v/v0.0.0-20190125194910-e68493906b83.mod": dial tcp: lookup proxy.golang.org: no such host
  make: *** [Makefile:52: server] Error 1
  make: *** [Makefile:49: generate] Error 1
cannot build derivation '/nix/store/gqfh1dsl6idnsjyxv9v53hxkdyrfhpqf-ycmd-2020-02-22.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hz5p2a0z60dp6krpcbp1ybp6qvzlcnir-vimplugin-YouCompleteMe-2020-07-03.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rrgfx5mjyikls09pagbpv769h0wxv9jl-env.drv': 4 dependencies couldn't be built
[106 built (3 failed), 1275 copied (3234.0 MiB), 995.5 MiB DL]
error: build of '/nix/store/rrgfx5mjyikls09pagbpv769h0wxv9jl-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/92243
4 packages failed to build:
lumo meguca vimPlugins.YouCompleteMe ycmd

1 package built:
iosevka
```
