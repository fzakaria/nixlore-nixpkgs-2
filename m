From: "bcardiff" <bcardiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] crystal: 1.2 -> 1.7
Date: Sat, 17 Dec 2022 22:43:19 +0000
Message-ID: <195606.c1356491277@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606#issuecomment-1356491277
X-GitHub-Login: bcardiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was doing a pass on this PR on a Mac M1 OSX 12.5.1.

I did `% nix-build -A crystal .` and got

1. A bunch of `ld: warning: directory not found for option '-L/nix/store/9vrr7g90akidbjjymngsp2rysapyj65c-crystal-1.6.2-lib/crystal'`

2. A compiler spec failure (same as CI). It can be skipped as other specs in the same situation by adding in `postPatch`:
```
        substituteInPlace spec/compiler/loader/unix_spec.cr \
          --replace 'it "parses file paths"' 'pending "parses file paths"'
```
This file exists since Crystal 1.3.0, so it needs to be conditionally applied or it will fails for crystal_1_2. Or prefix the substituteInPlace with `mkdir -p spec/compiler/loader;touch spec/compiler/loader/unix_spec.cr`

I guess we need an upstream patch similar to https://github.com/crystal-lang/crystal/pull/12323 to handle the exact message.

output of compiler spec failure
```
  1) Crystal::Loader .parse parses file paths
     Failure/Error: expect_raises(Crystal::Loader::LoadError, /#{Dir.current}\/foobar\.o.+(No such file or directory|image not found)|Cannot open "#{Dir.current}\/foobar\.o"/) do

       Expected Crystal::Loader::LoadError with message matching /\/private\/tmp\/nix-build-crystal-1.6.2.drv-0\/source\/foobar\.o.+(No such file or directory|image not found)|Cannot open "\/private\/tmp\/nix-build-crystal-1.6.2.drv-0\/source\/foobar\.o"/, got #<Crystal::Loader::LoadError: cannot load /private/tmp/nix-build-crystal-1.6.2.drv-0/source/foobar.o (dlopen(/private/tmp/nix-build-crystal-1.6.2.drv-0/source/foobar.o, 0x0009): tried: '/private/tmp/nix-build-crystal-1.6.2.drv-0/source/foobar.o' (no such file))
       Linker arguments: foobar.o
       Search path: > with backtrace:
         # src/compiler/crystal/loader/unix.cr:84:25 in 'load_file'
         # src/compiler/crystal/loader.cr:39:7 in 'new'
         # src/compiler/crystal/loader/unix.cr:60:7 in 'parse:search_paths'
         # spec/compiler/loader/unix_spec.cr:32:9 in '->'
         # src/spec/example.cr:45:13 in 'internal_run'
         # src/spec/example.cr:33:16 in 'run'
         # src/spec/context.cr:18:23 in 'internal_run'
         # src/spec/context.cr:339:7 in 'run'
         # src/spec/context.cr:18:23 in 'internal_run'
         # src/spec/context.cr:339:7 in 'run'
         # src/spec/context.cr:18:23 in 'internal_run'
         # src/spec/context.cr:156:7 in 'run'
         # src/spec/dsl.cr:220:7 in '->'
         # src/crystal/at_exit_handlers.cr:14:19 in 'run'
         # src/crystal/main.cr:50:14 in 'exit'
         # src/crystal/main.cr:45:5 in 'main'
         # src/crystal/main.cr:127:3 in 'main'

     # spec/compiler/loader/unix_spec.cr:31
```
Besides that, the compiler seems to work fine in this environment.

Regarding the `ld: warning: object file (...) was built for newer macOS version (12.0) than being linked (11.0)` I believe those will go away if we set `MACOSX_DEPLOYMENT_TARGET = "10.11";` somewhere. This was needed in the shell.nix in crystal repo. I'm surprissed it was not needed so far here, maybe something in the build environment changed along the road and something that was implicit needs to be explicit, not sure.

When I did `% nix-build -A crystal_1_2 .` I got

1. A bunch of `ld: warning: directory not found for option '-L/nix/store/s9qd4hb4mygv40jfvd0waxy7v9a5bc5s-crystal-1.2.2-lib/crystal'`

2. No compiler spec failures

Regarding "Undefined symbols for architecture x86_64: ___darwin_check_fd_set_overflow, referenced from:" error in x86_64 builds the only relevant thing I found is that it might be due to an xcode bug https://openradar.appspot.com/FB7647406 yet is a bug from 2020 Xcode 11.4, I'm not sure how to check if those are the current conditions.

What can I do to help this move forward?
