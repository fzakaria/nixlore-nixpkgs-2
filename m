From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rebar3 not bulding on mac M1 due to failed checks
Date: Mon, 12 Jul 2021 12:15:24 +0000
Message-ID: <130012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130012
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to install `beam.packages.erlangR23.rebar3` tries to compile the package (instead of fetching from binary cache) and the compilation fails on some tests from `rebar_file_utils_SUITE`.

For comparison:
  * on an M1 machine `nix-build -A beam.packages.erlangR24.rebar3` works, pulling from the binary cache,
  * on a NixOS machine `nix-build -A beam.packages.erlangR23.rebar3` works, even though it also compiles from source.
  * on a NixOS machine `nix-build -A beam.packages.erlangR24.rebar3` works, pulling from the binary cache.

**To Reproduce**
Steps to reproduce the behavior:
1. checkout nixpkgs @ `a164e1d0a17549cc4c238cfe9c32a0bac97b24e1` on an M1 machine,
2. try to build rebar3 with `nix-build -A beam.packages.erlangR23.rebar3`,
3. fail. The exact failures are:
	  ```
	  %%% rebar_file_utils_SUITE: ....
	  %%% rebar_file_utils_SUITE ==> reset_dir.reset_nonexistent_dir: FAILED
	  %%% rebar_file_utils_SUITE ==> {{badmatch,{error,eacces}},
	   [{rebar_file_utils_SUITE,reset_nonexistent_dir,1,
	                            [{file,"/private/tmp/nix-build-rebar3-3.16.1.drv-7/source/test/rebar_file_utils_SUITE.erl"},
	                             {line,101}]},
	    {test_server,ts_tc,3,[{file,"test_server.erl"},{line,1784}]},
	    {test_server,run_test_case_eval1,6,[{file,"test_server.erl"},{line,1293}]},
	    {test_server,run_test_case_eval,9,[{file,"test_server.erl"},{line,1225}]}]}
	  
	  %%% rebar_file_utils_SUITE ==> reset_dir.reset_empty_dir: FAILED
	  %%% rebar_file_utils_SUITE ==>
	  Failure/Error: ?assert(filelib : is_dir ( TmpDir ))
	    expected: true
	         got: false
	        line: 109
	  
	  %%% rebar_file_utils_SUITE ==> reset_dir.reset_dir: FAILED
	  %%% rebar_file_utils_SUITE ==>
	  Failure/Error: ?assert(filelib : is_dir ( TmpDir ))
	    expected: true
	         got: false
	        line: 118
	  ..........
	  %%% rebar_file_utils_SUITE ==> resolve_link: FAILED
	  %%% rebar_file_utils_SUITE ==> {{badmatch,{error,eacces}},
	   [{rebar_file_utils_SUITE,resolve_link,1,
	                            [{file,"/private/tmp/nix-build-rebar3-3.16.1.drv-7/source/test/rebar_file_utils_SUITE.erl"},
	                             {line,193}]},
	    {test_server,ts_tc,3,[{file,"test_server.erl"},{line,1784}]},
	    {test_server,run_test_case_eval1,6,[{file,"test_server.erl"},{line,1293}]},
	    {test_server,run_test_case_eval,9,[{file,"test_server.erl"},{line,1225}]}]}
	  ..
	  ```

**Expected behaviour**
The `beam.packages.erlangR23.rebar3` package should compile and preferably just fetch itself from the binary cache.

**Additional context**
As a background – I was trying to open a nix shell in a flakeified project that used to work on an M1 machine, but for some reason, it wanted to compile the world – gcc and all (and failed on some package). While writing this bug report it turned out that `awscli2` was the cause, which was added and apparently doesn't work on that commit on M1.

Anyway, while trying to fix this, at some point I tried to update nipkxgs to see if it will work with newer packages. When nix tried to compile `beam.packages.erlangR23.rebar3` (does it not have binary cache as well? If so, why?), it failed on some checks. I tried to disable them with overrides but was unable to for some reason (the tests built anyway). So at this point, I'm kinda stumped on what to to do to get this to work, other than reporting a bug.

**Notify maintainers**
FYI BEAM maintainers: @ankhers, @Br1ght0ne, @DianaOlympos,@gleber, @happysalada, @yurrriq 
(sorry if that's too much of a noise, was just following the template)

**Metadata**
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.5.0, macOS 11.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(jaen): `"darwin"`
 - channels(root): `"nixpkgs-21.11pre293818.afdb5675a18"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - beam.packages.erlangR23.rebar3
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130012
