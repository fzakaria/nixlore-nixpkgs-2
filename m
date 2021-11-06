From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-aggregator: 1.8.1 -> 2.10, fix build
Date: Sat, 06 Nov 2021 02:42:03 +0000
Message-ID: <144808.c962378958@nixpkgs.nixlore.dev>
In-Reply-To: <144808@nixpkgs.nixlore.dev>
References: <144808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144808#issuecomment-962378958
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can reproduce the error with nixpkgs-review, but not with my locally checked out copy - it builds fine there…
>
> https://imgur.com/qvnkOEv

Yeah, really strange. I also don't have a clue what the issue is.

However, the error that I got building on `master` with `nix-build` is the same error that I got in this PR with `nixpkgs-review`.
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/sahf9wz3pfs4fnk8js2f8qdlx70w6z47-git-aggregator-1.8.1.tar.gz
source root is git-aggregator-1.8.1
setting SOURCE_DATE_EPOCH to timestamp 1598628912 of file git-aggregator-1.8.1/setup.cfg
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/git_aggregator
copying git_aggregator/log.py -> build/lib/git_aggregator
copying git_aggregator/__init__.py -> build/lib/git_aggregator
copying git_aggregator/main.py -> build/lib/git_aggregator
copying git_aggregator/config.py -> build/lib/git_aggregator
copying git_aggregator/utils.py -> build/lib/git_aggregator
copying git_aggregator/repo.py -> build/lib/git_aggregator
copying git_aggregator/exception.py -> build/lib/git_aggregator
copying git_aggregator/_compat.py -> build/lib/git_aggregator
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/_compat.py -> build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/exception.py -> build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/repo.py -> build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/utils.py -> build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/config.py -> build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/main.py -> build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/__init__.py -> build/bdist.linux-x86_64/wheel/git_aggregator
copying build/lib/git_aggregator/log.py -> build/bdist.linux-x86_64/wheel/git_aggregator
running install_egg_info
running egg_info
writing git_aggregator.egg-info/PKG-INFO
writing dependency_links to git_aggregator.egg-info/dependency_links.txt
writing entry points to git_aggregator.egg-info/entry_points.txt
writing requirements to git_aggregator.egg-info/requires.txt
writing top-level names to git_aggregator.egg-info/top_level.txt
listing git files failed - pretending there aren't any
reading manifest file 'git_aggregator.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'git_aggregator.egg-info/SOURCES.txt'
Copying git_aggregator.egg-info to build/bdist.linux-x86_64/wheel/git_aggregator-1.8.1-py3.9.egg-info
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-x86_64/wheel/git_aggregator-1.8.1.dist-info/WHEEL
creating 'dist/git_aggregator-1.8.1-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'git_aggregator/__init__.py'
adding 'git_aggregator/_compat.py'
adding 'git_aggregator/config.py'
adding 'git_aggregator/exception.py'
adding 'git_aggregator/log.py'
adding 'git_aggregator/main.py'
adding 'git_aggregator/repo.py'
adding 'git_aggregator/utils.py'
adding 'git_aggregator-1.8.1.dist-info/LICENSE'
adding 'git_aggregator-1.8.1.dist-info/METADATA'
adding 'git_aggregator-1.8.1.dist-info/WHEEL'
adding 'git_aggregator-1.8.1.dist-info/entry_points.txt'
adding 'git_aggregator-1.8.1.dist-info/top_level.txt'
adding 'git_aggregator-1.8.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/git-aggregator-1.8.1/dist /build/git-aggregator-1.8.1
Processing ./git_aggregator-1.8.1-py2.py3-none-any.whl
Requirement already satisfied: kaptan in /nix/store/5mlg3bi6smkdzwkn4y8prddapi4g21mi-python3.9-kaptan-0.5.12/lib/python3.9/site-packages (from git-aggregator==1.8.1) (0.5.12)
Requirement already satisfied: colorama in /nix/store/wark7kwccm3kn06h5xwhhvv5rcg8331i-python3.9-colorama-0.4.4/lib/python3.9/site-packages (from git-aggregator==1.8.1) (0.4.4)
Requirement already satisfied: argcomplete in /nix/store/miha55k74gqiw600adi29nk5ajykk8sm-python3.9-argcomplete-1.12.3/lib/python3.9/site-packages (from git-aggregator==1.8.1) (1.12.3)
Requirement already satisfied: requests in /nix/store/wnd6rnxc2hqsam2r280xv4yy1bygd08n-python3.9-requests-2.26.0/lib/python3.9/site-packages (from git-aggregator==1.8.1) (2.26.0)
Requirement already satisfied: PyYAML<6,>=3.13 in /nix/store/v4hhw9hikcc98vxmiyzq6p2mgrwszscp-python3.9-PyYAML-5.4.1.1/lib/python3.9/site-packages (from kaptan->git-aggregator==1.8.1) (5.4.1)
Requirement already satisfied: certifi>=2017.4.17 in /nix/store/q6zv2g1pyjfzxphgsvr0qbm2xbfvx7jq-python3.9-certifi-2021.10.08/lib/python3.9/site-packages (from requests->git-aggregator==1.8.1) (2021.10.8)
Requirement already satisfied: urllib3<1.27,>=1.21.1 in /nix/store/lg6hps3px9isdhcm5jhv4x3c3xwpz3i7-python3.9-urllib3-1.26.7/lib/python3.9/site-packages (from requests->git-aggregator==1.8.1) (1.26.7)
Requirement already satisfied: idna<4,>=2.5 in /nix/store/bx6dm7hzd6dnbaifj0ydhiwxfqf90125-python3.9-idna-3.2/lib/python3.9/site-packages (from requests->git-aggregator==1.8.1) (3.2)
Requirement already satisfied: charset-normalizer~=2.0.0 in /nix/store/hmci2h8g3rydi7qrc9h2nmyvw9kff8l9-python3.9-charset-normalizer-2.0.5/lib/python3.9/site-packages (from requests->git-aggregator==1.8.1) (2.0.5)
Installing collected packages: git-aggregator
Successfully installed git-aggregator-1.8.1
/build/git-aggregator-1.8.1
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9gcvar4i0068s3xbbi18mwiv45l4iz80-git-aggregator-1.8.1
strip is /nix/store/4g5fidyk19akng9n91cql60ylrjq93s6-gcc-wrapper-10.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/9gcvar4i0068s3xbbi18mwiv45l4iz80-git-aggregator-1.8.1/lib  /nix/store/9gcvar4i0068s3xbbi18mwiv45l4iz80-git-aggregator-1.8.1/bin 
patching script interpreter paths in /nix/store/9gcvar4i0068s3xbbi18mwiv45l4iz80-git-aggregator-1.8.1
checking for references to /build/ in /nix/store/9gcvar4i0068s3xbbi18mwiv45l4iz80-git-aggregator-1.8.1...
Rewriting #!/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/bin/python3.9 to #!/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6
wrapping `/nix/store/9gcvar4i0068s3xbbi18mwiv45l4iz80-git-aggregator-1.8.1/bin/gitaggregate'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "setuptoolsCheckPhase" }
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
running egg_info
writing git_aggregator.egg-info/PKG-INFO
writing dependency_links to git_aggregator.egg-info/dependency_links.txt
writing entry points to git_aggregator.egg-info/entry_points.txt
writing requirements to git_aggregator.egg-info/requires.txt
writing top-level names to git_aggregator.egg-info/top_level.txt
listing git files failed - pretending there aren't any
reading manifest file 'git_aggregator.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'git_aggregator.egg-info/SOURCES.txt'
running build_ext
test_colors (tests.test_log.TestLog)
Test log.LEVEL_COLORS. ... [0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mtests.test_log[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mtest_log.test_colors()[30m[2m[1m:[0m[36m52[0m Color: Fore.BLUE
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mtests.test_log[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mtest_log.test_colors()[30m[2m[1m:[0m[36m53[0m Color: Fore.GREEN
[0m[33m[1m(W)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mtests.test_log[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mtest_log.test_colors()[30m[2m[1m:[0m[36m54[0m Color: Fore.YELLOW
[0m[31m[1m(E)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mtests.test_log[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mtest_log.test_colors()[30m[2m[1m:[0m[36m55[0m Color: Fore.RED
[0m[31m[1m(C)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mtests.test_log[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mtest_log.test_colors()[30m[2m[1m:[0m[36m56[0m Color: Fore.RED
ok
test_debug (tests.test_log.TestLog)
Test log.DebugLogFormatter. ... [0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mtests.test_log[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mtest_log.test_debug()[30m[2m[1m:[0m[36m42[0m This message SHOULD be visible.
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mtests.test_log[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mtest_log.test_debug()[30m[2m[1m:[0m[36m43[0m Message from MainThread.
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mtests.test_log[39m[0m  [34m[2m[1mrepo_name [39m[0m [32m[1mtest_log.test_debug()[30m[2m[1m:[0m[36m46[0m Message from repo_name.
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mtests.test_log[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mtest_log.test_debug()[30m[2m[1m:[0m[36m47[0m Hello again from MainThread.
ok
test_info (tests.test_log.TestLog)
Test log.LogFormatter. ... [0m[32m[1m(INFO)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mtests.test_log[39m[0m  [34m[2m[1mMainThread [39m[0m [0m Message from MainThread.
[0m[32m[1m(INFO)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mtests.test_log[39m[0m  [34m[2m[1mrepo_name [39m[0m [0m Message from repo_name.
[0m[32m[1m(INFO)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mtests.test_log[39m[0m  [34m[2m[1mMainThread [39m[0m [0m Hello again from MainThread.
ok
test_fetch_all_list (tests.test_config.TestConfig) ... ok
test_fetch_all_string (tests.test_config.TestConfig) ... ok
test_fetch_all_true (tests.test_config.TestConfig) ... ok
test_import_config (tests.test_config.TestConfig) ... /build/git-aggregator-1.8.1/tests/test_config.py:314: DeprecationWarning: Please use assertEqual instead.
  self.assertEquals(len(repos), 1)
ok
test_import_config__not_found (tests.test_config.TestConfig) ... ok
test_import_config_expand_env (tests.test_config.TestConfig)
It should expand environment variables in the config. ... ok
test_import_config_expand_env_from_file (tests.test_config.TestConfig)
It should expand the config with variables form file. ... ok
test_load (tests.test_config.TestConfig) ... ok
test_load_defaults (tests.test_config.TestConfig) ... ok
test_load_merges_exception (tests.test_config.TestConfig) ... ok
test_load_remotes_exception (tests.test_config.TestConfig) ... ok
test_load_shell_command_after (tests.test_config.TestConfig)
Shell command after are alway parser as a list ... ok
test_load_target_exception (tests.test_config.TestConfig) ... ok
test_depth (tests.test_repo.TestRepo)
Ensure `depth` is used correctly. ... [33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmp6caq6b0gtest_repo/remote1/.git/
[master (root-commit) 8639d27] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.[K
remote: Counting objects:  33% (1/3)[K
remote: Counting objects:  66% (2/3)[K
remote: Counting objects: 100% (3/3)[K
remote: Counting objects: 100% (3/3), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Receiving objects:  33% (1/3)
Receiving objects:  66% (2/3)
Receiving objects: 100% (3/3)
Receiving objects: 100% (3/3), done.
[master c83c0ad] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master e0bc654] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m173[0m Start aggregation of /build/tmp6caq6b0gtest_repo/dst
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.init_repository()[30m[2m[1m:[0m[36m196[0m Init empty git repository in /build/tmp6caq6b0gtest_repo/dst
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp6caq6b0gtest_repo/dst> call ['git', 'init', '/build/tmp6caq6b0gtest_repo/dst']
[33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmp6caq6b0gtest_repo/dst/.git/
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._switch_to_branch()[30m[2m[1m:[0m[36m251[0m Switch to branch agg
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp6caq6b0gtest_repo/dst> call ['git', 'checkout', '-B', 'agg']
Switched to a new branch 'agg'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp6caq6b0gtest_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote r1 <file:///build/tmp6caq6b0gtest_repo/remote1>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp6caq6b0gtest_repo/dst> call ['git', 'remote', 'add', 'r1', 'file:///build/tmp6caq6b0gtest_repo/remote1']
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp6caq6b0gtest_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote r2 <file:///build/tmp6caq6b0gtest_repo/remote2>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp6caq6b0gtest_repo/dst> call ['git', 'remote', 'add', 'r2', 'file:///build/tmp6caq6b0gtest_repo/remote2']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.fetch()[30m[2m[1m:[0m[36m201[0m Fetching required remotes
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp6caq6b0gtest_repo/dst> call ('git', 'fetch', '--depth', '2', 'r1', 'master')
remote: Enumerating objects: 6, done.[K
remote: Counting objects:  16% (1/6)[K
remote: Counting objects:  33% (2/6)[K
remote: Counting objects:  50% (3/6)[K
remote: Counting objects:  66% (4/6)[K
remote: Counting objects:  83% (5/6)[K
remote: Counting objects: 100% (6/6)[K
remote: Counting objects: 100% (6/6), done.[K
remote: Compressing objects:  50% (1/2)[K
remote: Compressing objects: 100% (2/2)[K
remote: Compressing objects: 100% (2/2), done.[K
remote: Total 6 (delta 0), reused 0 (delta 0), pack-reused 0[K
Unpacking objects:  16% (1/6)
Unpacking objects:  33% (2/6)
Unpacking objects:  50% (3/6)
Unpacking objects:  66% (4/6)
Unpacking objects:  83% (5/6)
Unpacking objects: 100% (6/6)
Unpacking objects: 100% (6/6), 388 bytes | 388.00 KiB/s, done.
From file:///build/tmp6caq6b0gtest_repo/remote1
 * branch            master     -> FETCH_HEAD
 * [new branch]      master     -> r1/master
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp6caq6b0gtest_repo/dst> call ('git', 'fetch', '--depth', '2', 'r2', 'b2')
remote: Enumerating objects: 4, done.[K
remote: Counting objects:  25% (1/4)[K
remote: Counting objects:  50% (2/4)[K
remote: Counting objects:  75% (3/4)[K
remote: Counting objects: 100% (4/4)[K
remote: Counting objects: 100% (4/4), done.[K
remote: Compressing objects:  50% (1/2)[K
remote: Compressing objects: 100% (2/2)[K
remote: Compressing objects: 100% (2/2), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Unpacking objects:  33% (1/3)
Unpacking objects:  66% (2/3)
Unpacking objects: 100% (3/3)
Unpacking objects: 100% (3/3), 243 bytes | 243.00 KiB/s, done.
From file:///build/tmp6caq6b0gtest_repo/remote2
 * branch            b2         -> FETCH_HEAD
 * [new branch]      b2         -> r2/b2
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r1, master
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp6caq6b0gtest_repo/dst> call ('git', 'pull', '--no-edit', '--depth', '2', 'r1', 'master')
remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0[K
From file:///build/tmp6caq6b0gtest_repo/remote1
 * branch            master     -> FETCH_HEAD
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r2, b2
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp6caq6b0gtest_repo/dst> call ('git', 'pull', '--no-edit', '--depth', '2', 'r2', 'b2')
remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0[K
From file:///build/tmp6caq6b0gtest_repo/remote2
 * branch            b2         -> FETCH_HEAD
[33mhint: You have divergent branches and need to specify how to reconcile them.[m
[33mhint: You can do so by running one of the following commands sometime before[m
[33mhint: your next pull:[m
[33mhint: [m
[33mhint:   git config pull.rebase false  # merge (the default strategy)[m
[33mhint:   git config pull.rebase true   # rebase[m
[33mhint:   git config pull.ff only       # fast-forward only[m
[33mhint: [m
[33mhint: You can replace "git config" with "git config --global" to set a default[m
[33mhint: preference for all repositories. You can also pass --rebase, --no-rebase,[m
[33mhint: or --ff-only on the command line to override the configured default per[m
[33mhint: invocation.[m
fatal: Need to specify how to reconcile divergent branches.
[0m[31m[1m(E)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m162[0m /build/tmp6caq6b0gtest_repo/dst> error calling ('git', 'pull', '--no-edit', '--depth', '2', 'r2', 'b2')
ERROR
test_depth_1 (tests.test_repo.TestRepo)
Ensure a simple shallow clone with 1 commit works. ... [33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmpu2a0de3ztest_repo/remote1/.git/
[master (root-commit) 8639d27] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.[K
remote: Counting objects:  33% (1/3)[K
remote: Counting objects:  66% (2/3)[K
remote: Counting objects: 100% (3/3)[K
remote: Counting objects: 100% (3/3), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Receiving objects:  33% (1/3)
Receiving objects:  66% (2/3)
Receiving objects: 100% (3/3)
Receiving objects: 100% (3/3), done.
[master c83c0ad] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master e0bc654] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m173[0m Start aggregation of /build/tmpu2a0de3ztest_repo/dst
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.init_repository()[30m[2m[1m:[0m[36m196[0m Init empty git repository in /build/tmpu2a0de3ztest_repo/dst
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpu2a0de3ztest_repo/dst> call ['git', 'init', '/build/tmpu2a0de3ztest_repo/dst']
[33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmpu2a0de3ztest_repo/dst/.git/
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._switch_to_branch()[30m[2m[1m:[0m[36m251[0m Switch to branch master
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpu2a0de3ztest_repo/dst> call ['git', 'checkout', '-B', 'master']
Switched to a new branch 'master'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpu2a0de3ztest_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote shallow <file:///build/tmpu2a0de3ztest_repo/remote1>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpu2a0de3ztest_repo/dst> call ['git', 'remote', 'add', 'shallow', 'file:///build/tmpu2a0de3ztest_repo/remote1']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.fetch()[30m[2m[1m:[0m[36m201[0m Fetching required remotes
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpu2a0de3ztest_repo/dst> call ('git', 'fetch', '--depth', '1', 'shallow', 'master')
remote: Enumerating objects: 3, done.[K
remote: Counting objects:  33% (1/3)[K
remote: Counting objects:  66% (2/3)[K
remote: Counting objects: 100% (3/3)[K
remote: Counting objects: 100% (3/3), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Unpacking objects:  33% (1/3)
Unpacking objects:  66% (2/3)
Unpacking objects: 100% (3/3)
Unpacking objects: 100% (3/3), 213 bytes | 213.00 KiB/s, done.
From file:///build/tmpu2a0de3ztest_repo/remote1
 * branch            master     -> FETCH_HEAD
 * [new branch]      master     -> shallow/master
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull shallow, master
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpu2a0de3ztest_repo/dst> call ('git', 'pull', '--no-edit', '--depth', '1', 'shallow', 'master')
remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0[K
From file:///build/tmpu2a0de3ztest_repo/remote1
 * branch            master     -> FETCH_HEAD
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._execute_shell_command_after()[30m[2m[1m:[0m[36m255[0m Execute shell after commands
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m193[0m End aggregation of /build/tmpu2a0de3ztest_repo/dst
ok
test_force (tests.test_repo.TestRepo)
Ensure --force works fine. ... [33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmpl5sg2f52test_repo/remote1/.git/
[master (root-commit) 8639d27] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.[K
remote: Counting objects:  33% (1/3)[K
remote: Counting objects:  66% (2/3)[K
remote: Counting objects: 100% (3/3)[K
remote: Counting objects: 100% (3/3), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Receiving objects:  33% (1/3)
Receiving objects:  66% (2/3)
Receiving objects: 100% (3/3)
Receiving objects: 100% (3/3), done.
[master c83c0ad] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master e0bc654] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m173[0m Start aggregation of /build/tmpl5sg2f52test_repo/dst
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.init_repository()[30m[2m[1m:[0m[36m196[0m Init empty git repository in /build/tmpl5sg2f52test_repo/dst
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ['git', 'init', '/build/tmpl5sg2f52test_repo/dst']
[33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmpl5sg2f52test_repo/dst/.git/
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._switch_to_branch()[30m[2m[1m:[0m[36m251[0m Switch to branch agg1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ['git', 'checkout', '-B', 'agg1']
Switched to a new branch 'agg1'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote r1 <file:///build/tmpl5sg2f52test_repo/remote1>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ['git', 'remote', 'add', 'r1', 'file:///build/tmpl5sg2f52test_repo/remote1']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.fetch()[30m[2m[1m:[0m[36m201[0m Fetching required remotes
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ('git', 'fetch', 'r1', 'tag1')
remote: Enumerating objects: 3, done.[K
remote: Counting objects:  33% (1/3)[K
remote: Counting objects:  66% (2/3)[K
remote: Counting objects: 100% (3/3)[K
remote: Counting objects: 100% (3/3), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Unpacking objects:  33% (1/3)
Unpacking objects:  66% (2/3)
Unpacking objects: 100% (3/3)
Unpacking objects: 100% (3/3), 187 bytes | 187.00 KiB/s, done.
From file:///build/tmpl5sg2f52test_repo/remote1
 * tag               tag1       -> FETCH_HEAD
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r1, tag1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ('git', 'pull', '--no-edit', 'r1', 'tag1')
From file:///build/tmpl5sg2f52test_repo/remote1
 * tag               tag1       -> FETCH_HEAD
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._execute_shell_command_after()[30m[2m[1m:[0m[36m255[0m Execute shell after commands
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m193[0m End aggregation of /build/tmpl5sg2f52test_repo/dst
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m173[0m Start aggregation of /build/tmpl5sg2f52test_repo/dst
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._switch_to_branch()[30m[2m[1m:[0m[36m251[0m Switch to branch agg1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ['git', 'checkout', '-B', 'agg1']
Reset branch 'agg1'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m299[0m Remote already exists r1 <file:///build/tmpl5sg2f52test_repo/remote1>
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.fetch()[30m[2m[1m:[0m[36m201[0m Fetching required remotes
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ('git', 'fetch', 'r1', 'tag1')
From file:///build/tmpl5sg2f52test_repo/remote1
 * tag               tag1       -> FETCH_HEAD
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._check_status()[30m[2m[1m:[0m[36m216[0m Checking repo status
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ['git', 'status', '--porcelain']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m173[0m Start aggregation of /build/tmpl5sg2f52test_repo/dst
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._switch_to_branch()[30m[2m[1m:[0m[36m251[0m Switch to branch agg1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ['git', 'checkout', '-B', 'agg1']
Reset branch 'agg1'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m299[0m Remote already exists r1 <file:///build/tmpl5sg2f52test_repo/remote1>
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.fetch()[30m[2m[1m:[0m[36m201[0m Fetching required remotes
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ('git', 'fetch', 'r1', 'tag1')
From file:///build/tmpl5sg2f52test_repo/remote1
 * tag               tag1       -> FETCH_HEAD
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._reset_to()[30m[2m[1m:[0m[36m237[0m Reset branch to r1 tag1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ['git', 'ls-remote', 'r1', 'tag1']
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ['git', 'reset', '--hard', '8639d271f5519bff36cc7a70bb74934e960d29d9']
HEAD is now at 8639d27 initial commit
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpl5sg2f52test_repo/dst> call ['git', 'clean', '-ffd']
Removing dummy
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._execute_shell_command_after()[30m[2m[1m:[0m[36m255[0m Execute shell after commands
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m193[0m End aggregation of /build/tmpl5sg2f52test_repo/dst
ok
test_minimal (tests.test_repo.TestRepo) ... [33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmpqtw5txigtest_repo/remote1/.git/
[master (root-commit) 8639d27] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.[K
remote: Counting objects:  33% (1/3)[K
remote: Counting objects:  66% (2/3)[K
remote: Counting objects: 100% (3/3)[K
remote: Counting objects: 100% (3/3), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Receiving objects:  33% (1/3)
Receiving objects:  66% (2/3)
Receiving objects: 100% (3/3)
Receiving objects: 100% (3/3), done.
[master c83c0ad] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master e0bc654] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m173[0m Start aggregation of /build/tmpqtw5txigtest_repo/dst
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.init_repository()[30m[2m[1m:[0m[36m196[0m Init empty git repository in /build/tmpqtw5txigtest_repo/dst
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpqtw5txigtest_repo/dst> call ['git', 'init', '/build/tmpqtw5txigtest_repo/dst']
[33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmpqtw5txigtest_repo/dst/.git/
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._switch_to_branch()[30m[2m[1m:[0m[36m251[0m Switch to branch agg1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpqtw5txigtest_repo/dst> call ['git', 'checkout', '-B', 'agg1']
Switched to a new branch 'agg1'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpqtw5txigtest_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote r1 <file:///build/tmpqtw5txigtest_repo/remote1>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpqtw5txigtest_repo/dst> call ['git', 'remote', 'add', 'r1', 'file:///build/tmpqtw5txigtest_repo/remote1']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.fetch()[30m[2m[1m:[0m[36m201[0m Fetching required remotes
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpqtw5txigtest_repo/dst> call ('git', 'fetch', 'r1', 'tag1')
remote: Enumerating objects: 3, done.[K
remote: Counting objects:  33% (1/3)[K
remote: Counting objects:  66% (2/3)[K
remote: Counting objects: 100% (3/3)[K
remote: Counting objects: 100% (3/3), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Unpacking objects:  33% (1/3)
Unpacking objects:  66% (2/3)
Unpacking objects: 100% (3/3)
Unpacking objects: 100% (3/3), 187 bytes | 187.00 KiB/s, done.
From file:///build/tmpqtw5txigtest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r1, tag1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpqtw5txigtest_repo/dst> call ('git', 'pull', '--no-edit', 'r1', 'tag1')
From file:///build/tmpqtw5txigtest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._execute_shell_command_after()[30m[2m[1m:[0m[36m255[0m Execute shell after commands
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m193[0m End aggregation of /build/tmpqtw5txigtest_repo/dst
ok
test_multithreading (tests.test_repo.TestRepo)
Clone two repos and do a merge in a third one, simultaneously. ... [33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmpnizb4rywtest_repo/remote1/.git/
[master (root-commit) 8639d27] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.[K
remote: Counting objects:  33% (1/3)[K
remote: Counting objects:  66% (2/3)[K
remote: Counting objects: 100% (3/3)[K
remote: Counting objects: 100% (3/3), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Receiving objects:  33% (1/3)
Receiving objects:  66% (2/3)
Receiving objects: 100% (3/3)
Receiving objects: 100% (3/3), done.
[master c83c0ad] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master e0bc654] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.main[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mmain.aggregate_repo()[30m[2m[1m:[0m[36m213[0m <git_aggregator.repo.Repo object at 0x7ffff5c70a00>
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m173[0m Start aggregation of /build/tmpnizb4rywtest_repo/repo1
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mrepo.init_repository()[30m[2m[1m:[0m[36m196[0m Init empty git repository in /build/tmpnizb4rywtest_repo/repo1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo1> call ['git', 'init', '/build/tmpnizb4rywtest_repo/repo1']
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.main[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mmain.aggregate_repo()[30m[2m[1m:[0m[36m213[0m <git_aggregator.repo.Repo object at 0x7ffff5c70400>
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m173[0m Start aggregation of /build/tmpnizb4rywtest_repo/repo2
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.main[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mmain.aggregate_repo()[30m[2m[1m:[0m[36m213[0m <git_aggregator.repo.Repo object at 0x7ffff5c70d30>
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mrepo.init_repository()[30m[2m[1m:[0m[36m196[0m Init empty git repository in /build/tmpnizb4rywtest_repo/repo2
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m173[0m Start aggregation of /build/tmpnizb4rywtest_repo/repo3
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo2> call ['git', 'init', '/build/tmpnizb4rywtest_repo/repo2']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo.init_repository()[30m[2m[1m:[0m[36m196[0m Init empty git repository in /build/tmpnizb4rywtest_repo/repo3
[33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmpnizb4rywtest_repo/repo1/.git/
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo3> call ['git', 'init', '/build/tmpnizb4rywtest_repo/repo3']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mrepo._switch_to_branch()[30m[2m[1m:[0m[36m251[0m Switch to branch agg
[33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo1> call ['git', 'checkout', '-B', 'agg']
Initialized empty Git repository in /build/tmpnizb4rywtest_repo/repo2/.git/
[33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mrepo._switch_to_branch()[30m[2m[1m:[0m[36m251[0m Switch to branch agg
Initialized empty Git repository in /build/tmpnizb4rywtest_repo/repo3/.git/
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo2> call ['git', 'checkout', '-B', 'agg']
Switched to a new branch 'agg'
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo._switch_to_branch()[30m[2m[1m:[0m[36m251[0m Switch to branch agg
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo3> call ['git', 'checkout', '-B', 'agg']
Switched to a new branch 'agg'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo1> call ['git', 'remote', '-v']
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo2> call ['git', 'remote', '-v']
Switched to a new branch 'agg'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo3> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote r1 <file:///build/tmpnizb4rywtest_repo/remote1>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo1> call ['git', 'remote', 'add', 'r1', 'file:///build/tmpnizb4rywtest_repo/remote1']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote r2 <file:///build/tmpnizb4rywtest_repo/remote2>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo2> call ['git', 'remote', 'add', 'r2', 'file:///build/tmpnizb4rywtest_repo/remote2']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote r1 <file:///build/tmpnizb4rywtest_repo/remote1>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo3> call ['git', 'remote', 'add', 'r1', 'file:///build/tmpnizb4rywtest_repo/remote1']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mrepo.fetch()[30m[2m[1m:[0m[36m201[0m Fetching required remotes
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo1> call ('git', 'fetch', 'r1', 'tag1')
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mrepo.fetch()[30m[2m[1m:[0m[36m201[0m Fetching required remotes
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo2> call ('git', 'fetch', 'r2', 'b2')
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo3> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote r2 <file:///build/tmpnizb4rywtest_repo/remote2>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo3> call ['git', 'remote', 'add', 'r2', 'file:///build/tmpnizb4rywtest_repo/remote2']
remote: Enumerating objects: 3, done.[K
remote: Counting objects:  33% (1/3)[K
remote: Counting objects:  66% (2/3)[K
remote: Counting objects: 100% (3/3)[K
remote: Counting objects: 100% (3/3), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
remote: Enumerating objects: 6, done.[K
remote: Counting objects:  16% (1/6)[K
remote: Counting objects:  33% (2/6)[K
remote: Counting objects:  50% (3/6)[K
remote: Counting objects:  66% (4/6)[K
remote: Counting objects:  83% (5/6)[K
remote: Counting objects: 100% (6/6)[K
remote: Counting objects: 100% (6/6), done.[K
Unpacking objects:  33% (1/3)
remote: Compressing objects:  33% (1/3)[K
remote: Compressing objects:  66% (2/3)[K
remote: Compressing objects: 100% (3/3)[K
Unpacking objects:  66% (2/3)
remote: Compressing objects: 100% (3/3), done.[K
Unpacking objects: 100% (3/3)
Unpacking objects: 100% (3/3), 187 bytes | 187.00 KiB/s, done.
remote: Total 6 (delta 0), reused 3 (delta 0), pack-reused 0[K
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo.fetch()[30m[2m[1m:[0m[36m201[0m Fetching required remotes
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo3> call ('git', 'fetch', 'r1', 'tag1')
Unpacking objects:  16% (1/6)
Unpacking objects:  33% (2/6)
Unpacking objects:  50% (3/6)
From file:///build/tmpnizb4rywtest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
Unpacking objects:  66% (4/6)
Unpacking objects:  83% (5/6)
Unpacking objects: 100% (6/6)
Unpacking objects: 100% (6/6), 418 bytes | 418.00 KiB/s, done.
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r1, tag1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo1> call ('git', 'pull', '--no-edit', 'r1', 'tag1')
From file:///build/tmpnizb4rywtest_repo/remote2
 * branch            b2         -> FETCH_HEAD
 * [new branch]      b2         -> r2/b2
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r2, b2
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo2> call ('git', 'pull', '--no-edit', 'r2', 'b2')
remote: Enumerating objects: 3, done.[K
remote: Counting objects:  33% (1/3)[K
remote: Counting objects:  66% (2/3)[K
remote: Counting objects: 100% (3/3)[K
remote: Counting objects: 100% (3/3), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Unpacking objects:  33% (1/3)
Unpacking objects:  66% (2/3)
Unpacking objects: 100% (3/3)
Unpacking objects: 100% (3/3), 187 bytes | 187.00 KiB/s, done.
From file:///build/tmpnizb4rywtest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
From file:///build/tmpnizb4rywtest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo3> call ('git', 'fetch', 'r2', 'b2')
From file:///build/tmpnizb4rywtest_repo/remote2
 * branch            b2         -> FETCH_HEAD
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mrepo._execute_shell_command_after()[30m[2m[1m:[0m[36m255[0m Execute shell after commands
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo1 [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m193[0m End aggregation of /build/tmpnizb4rywtest_repo/repo1
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mrepo._execute_shell_command_after()[30m[2m[1m:[0m[36m255[0m Execute shell after commands
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo2 [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m193[0m End aggregation of /build/tmpnizb4rywtest_repo/repo2
remote: Enumerating objects: 6, done.[K
remote: Counting objects:  16% (1/6)[K
remote: Counting objects:  33% (2/6)[K
remote: Counting objects:  50% (3/6)[K
remote: Counting objects:  66% (4/6)[K
remote: Counting objects:  83% (5/6)[K
remote: Counting objects: 100% (6/6)[K
remote: Counting objects: 100% (6/6), done.[K
remote: Compressing objects:  33% (1/3)[K
remote: Compressing objects:  66% (2/3)[K
remote: Compressing objects: 100% (3/3)[K
remote: Compressing objects: 100% (3/3), done.[K
remote: Total 6 (delta 0), reused 3 (delta 0), pack-reused 0[K
Unpacking objects:  16% (1/6)
Unpacking objects:  33% (2/6)
Unpacking objects:  50% (3/6)
Unpacking objects:  66% (4/6)
Unpacking objects:  83% (5/6)
Unpacking objects: 100% (6/6)
Unpacking objects: 100% (6/6), 418 bytes | 418.00 KiB/s, done.
From file:///build/tmpnizb4rywtest_repo/remote2
 * branch            b2         -> FETCH_HEAD
 * [new branch]      b2         -> r2/b2
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r1, tag1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo3> call ('git', 'pull', '--no-edit', 'r1', 'tag1')
From file:///build/tmpnizb4rywtest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r2, b2
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnizb4rywtest_repo/repo3> call ('git', 'pull', '--no-edit', 'r2', 'b2')
From file:///build/tmpnizb4rywtest_repo/remote2
 * branch            b2         -> FETCH_HEAD
Updating 8639d27..e0bc654
Fast-forward
 tracked2 | 1 [32m+[m
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo._execute_shell_command_after()[30m[2m[1m:[0m[36m255[0m Execute shell after commands
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mrepo3 [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m193[0m End aggregation of /build/tmpnizb4rywtest_repo/repo3
ok
test_simple_merge (tests.test_repo.TestRepo) ... [33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmpnkyfaxyutest_repo/remote1/.git/
[master (root-commit) 8639d27] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.[K
remote: Counting objects:  33% (1/3)[K
remote: Counting objects:  66% (2/3)[K
remote: Counting objects: 100% (3/3)[K
remote: Counting objects: 100% (3/3), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Receiving objects:  33% (1/3)
Receiving objects:  66% (2/3)
Receiving objects: 100% (3/3)
Receiving objects: 100% (3/3), done.
[master c83c0ad] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master e0bc654] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m173[0m Start aggregation of /build/tmpnkyfaxyutest_repo/dst
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.init_repository()[30m[2m[1m:[0m[36m196[0m Init empty git repository in /build/tmpnkyfaxyutest_repo/dst
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnkyfaxyutest_repo/dst> call ['git', 'init', '/build/tmpnkyfaxyutest_repo/dst']
[33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmpnkyfaxyutest_repo/dst/.git/
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._switch_to_branch()[30m[2m[1m:[0m[36m251[0m Switch to branch agg
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnkyfaxyutest_repo/dst> call ['git', 'checkout', '-B', 'agg']
Switched to a new branch 'agg'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnkyfaxyutest_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote r1 <file:///build/tmpnkyfaxyutest_repo/remote1>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnkyfaxyutest_repo/dst> call ['git', 'remote', 'add', 'r1', 'file:///build/tmpnkyfaxyutest_repo/remote1']
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnkyfaxyutest_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote r2 <file:///build/tmpnkyfaxyutest_repo/remote2>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnkyfaxyutest_repo/dst> call ['git', 'remote', 'add', 'r2', 'file:///build/tmpnkyfaxyutest_repo/remote2']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.fetch()[30m[2m[1m:[0m[36m201[0m Fetching required remotes
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnkyfaxyutest_repo/dst> call ('git', 'fetch', 'r1')
remote: Enumerating objects: 6, done.[K
remote: Counting objects:  16% (1/6)[K
remote: Counting objects:  33% (2/6)[K
remote: Counting objects:  50% (3/6)[K
remote: Counting objects:  66% (4/6)[K
remote: Counting objects:  83% (5/6)[K
remote: Counting objects: 100% (6/6)[K
remote: Counting objects: 100% (6/6), done.[K
remote: Compressing objects:  50% (1/2)[K
remote: Compressing objects: 100% (2/2)[K
remote: Compressing objects: 100% (2/2), done.[K
remote: Total 6 (delta 0), reused 0 (delta 0), pack-reused 0[K
Unpacking objects:  16% (1/6)
Unpacking objects:  33% (2/6)
Unpacking objects:  50% (3/6)
Unpacking objects:  66% (4/6)
Unpacking objects:  83% (5/6)
Unpacking objects: 100% (6/6)
Unpacking objects: 100% (6/6), 388 bytes | 388.00 KiB/s, done.
From file:///build/tmpnkyfaxyutest_repo/remote1
 * [new branch]      master     -> r1/master
 * [new tag]         tag1       -> tag1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnkyfaxyutest_repo/dst> call ('git', 'fetch', 'r2')
remote: Enumerating objects: 4, done.[K
remote: Counting objects:  25% (1/4)[K
remote: Counting objects:  50% (2/4)[K
remote: Counting objects:  75% (3/4)[K
remote: Counting objects: 100% (4/4)[K
remote: Counting objects: 100% (4/4), done.[K
remote: Compressing objects:  50% (1/2)[K
remote: Compressing objects: 100% (2/2)[K
remote: Compressing objects: 100% (2/2), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Unpacking objects:  33% (1/3)
Unpacking objects:  66% (2/3)
Unpacking objects: 100% (3/3)
Unpacking objects: 100% (3/3), 243 bytes | 243.00 KiB/s, done.
From file:///build/tmpnkyfaxyutest_repo/remote2
 * [new branch]      b2         -> r2/b2
 * [new branch]      master     -> r2/master
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r1, tag1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnkyfaxyutest_repo/dst> call ('git', 'pull', '--no-edit', 'r1', 'tag1')
From file:///build/tmpnkyfaxyutest_repo/remote1
 * tag               tag1       -> FETCH_HEAD
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r2, b'e0bc6549bdd303df3eb789594df33ca14ae217ee'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnkyfaxyutest_repo/dst> call ('git', 'pull', '--no-edit', 'r2', b'e0bc6549bdd303df3eb789594df33ca14ae217ee')
From file:///build/tmpnkyfaxyutest_repo/remote2
 * branch            e0bc6549bdd303df3eb789594df33ca14ae217ee -> FETCH_HEAD
Updating 8639d27..e0bc654
Fast-forward
 tracked2 | 1 [32m+[m
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._execute_shell_command_after()[30m[2m[1m:[0m[36m255[0m Execute shell after commands
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m193[0m End aggregation of /build/tmpnkyfaxyutest_repo/dst
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.push()[30m[2m[1m:[0m[36m211[0m Push agg to r1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnkyfaxyutest_repo/dst> call ['git', 'push', '-f', 'r1', 'agg']
Enumerating objects: 4, done.
Counting objects:  25% (1/4)
Counting objects:  50% (2/4)
Counting objects:  75% (3/4)
Counting objects: 100% (4/4)
Counting objects: 100% (4/4), done.
Delta compression using up to 6 threads
Compressing objects:  50% (1/2)
Compressing objects: 100% (2/2)
Compressing objects: 100% (2/2), done.
Writing objects:  33% (1/3)
Writing objects:  66% (2/3)
Writing objects: 100% (3/3)
Writing objects: 100% (3/3), 263 bytes | 263.00 KiB/s, done.
Total 3 (delta 0), reused 0 (delta 0), pack-reused 0
To file:///build/tmpnkyfaxyutest_repo/remote1
 * [new branch]      agg -> agg
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:35[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpnkyfaxyutest_repo/dst> call ['git', 'ls-remote', 'r1', 'agg']
/build/git-aggregator-1.8.1/tests/test_repo.py:150: DeprecationWarning: Please use assertEqual instead.
  self.assertEquals(rtype, 'branch')
ok
test_update_aggregate (tests.test_repo.TestRepo) ... [33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmpp5gqatwrtest_repo/remote1/.git/
[master (root-commit) 8639d27] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.[K
remote: Counting objects:  33% (1/3)[K
remote: Counting objects:  66% (2/3)[K
remote: Counting objects: 100% (3/3)[K
remote: Counting objects: 100% (3/3), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Receiving objects:  33% (1/3)
Receiving objects:  66% (2/3)
Receiving objects: 100% (3/3)
Receiving objects: 100% (3/3), done.
[master 05f4a8b] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master 1b1b8f0] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m173[0m Start aggregation of /build/tmpp5gqatwrtest_repo/dst
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.init_repository()[30m[2m[1m:[0m[36m196[0m Init empty git repository in /build/tmpp5gqatwrtest_repo/dst
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpp5gqatwrtest_repo/dst> call ['git', 'init', '/build/tmpp5gqatwrtest_repo/dst']
[33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmpp5gqatwrtest_repo/dst/.git/
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._switch_to_branch()[30m[2m[1m:[0m[36m251[0m Switch to branch agg
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpp5gqatwrtest_repo/dst> call ['git', 'checkout', '-B', 'agg']
Switched to a new branch 'agg'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpp5gqatwrtest_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote r1 <file:///build/tmpp5gqatwrtest_repo/remote1>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpp5gqatwrtest_repo/dst> call ['git', 'remote', 'add', 'r1', 'file:///build/tmpp5gqatwrtest_repo/remote1']
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpp5gqatwrtest_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote r2 <file:///build/tmpp5gqatwrtest_repo/remote2>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpp5gqatwrtest_repo/dst> call ['git', 'remote', 'add', 'r2', 'file:///build/tmpp5gqatwrtest_repo/remote2']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.fetch()[30m[2m[1m:[0m[36m201[0m Fetching required remotes
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpp5gqatwrtest_repo/dst> call ('git', 'fetch', 'r1')
remote: Enumerating objects: 6, done.[K
remote: Counting objects:  16% (1/6)[K
remote: Counting objects:  33% (2/6)[K
remote: Counting objects:  50% (3/6)[K
remote: Counting objects:  66% (4/6)[K
remote: Counting objects:  83% (5/6)[K
remote: Counting objects: 100% (6/6)[K
remote: Counting objects: 100% (6/6), done.[K
remote: Compressing objects:  50% (1/2)[K
remote: Compressing objects: 100% (2/2)[K
remote: Compressing objects: 100% (2/2), done.[K
remote: Total 6 (delta 0), reused 0 (delta 0), pack-reused 0[K
Unpacking objects:  16% (1/6)
Unpacking objects:  33% (2/6)
Unpacking objects:  50% (3/6)
Unpacking objects:  66% (4/6)
Unpacking objects:  83% (5/6)
Unpacking objects: 100% (6/6)
Unpacking objects: 100% (6/6), 388 bytes | 388.00 KiB/s, done.
From file:///build/tmpp5gqatwrtest_repo/remote1
 * [new branch]      master     -> r1/master
 * [new tag]         tag1       -> tag1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpp5gqatwrtest_repo/dst> call ('git', 'fetch', 'r2')
remote: Enumerating objects: 4, done.[K
remote: Counting objects:  25% (1/4)[K
remote: Counting objects:  50% (2/4)[K
remote: Counting objects:  75% (3/4)[K
remote: Counting objects: 100% (4/4)[K
remote: Counting objects: 100% (4/4), done.[K
remote: Compressing objects:  50% (1/2)[K
remote: Compressing objects: 100% (2/2)[K
remote: Compressing objects: 100% (2/2), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Unpacking objects:  33% (1/3)
Unpacking objects:  66% (2/3)
Unpacking objects: 100% (3/3)
Unpacking objects: 100% (3/3), 243 bytes | 243.00 KiB/s, done.
From file:///build/tmpp5gqatwrtest_repo/remote2
 * [new branch]      b2         -> r2/b2
 * [new branch]      master     -> r2/master
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r1, master
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpp5gqatwrtest_repo/dst> call ('git', 'pull', '--no-edit', 'r1', 'master')
From file:///build/tmpp5gqatwrtest_repo/remote1
 * branch            master     -> FETCH_HEAD
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r2, b'1b1b8f0af9f29f1b2a58442c0abb73699725c219'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmpp5gqatwrtest_repo/dst> call ('git', 'pull', '--no-edit', 'r2', b'1b1b8f0af9f29f1b2a58442c0abb73699725c219')
From file:///build/tmpp5gqatwrtest_repo/remote2
 * branch            1b1b8f0af9f29f1b2a58442c0abb73699725c219 -> FETCH_HEAD
[33mhint: You have divergent branches and need to specify how to reconcile them.[m
[33mhint: You can do so by running one of the following commands sometime before[m
[33mhint: your next pull:[m
[33mhint: [m
[33mhint:   git config pull.rebase false  # merge (the default strategy)[m
[33mhint:   git config pull.rebase true   # rebase[m
[33mhint:   git config pull.ff only       # fast-forward only[m
[33mhint: [m
[33mhint: You can replace "git config" with "git config --global" to set a default[m
[33mhint: preference for all repositories. You can also pass --rebase, --no-rebase,[m
[33mhint: or --ff-only on the command line to override the configured default per[m
[33mhint: invocation.[m
fatal: Need to specify how to reconcile divergent branches.
[0m[31m[1m(E)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m162[0m /build/tmpp5gqatwrtest_repo/dst> error calling ('git', 'pull', '--no-edit', 'r2', b'1b1b8f0af9f29f1b2a58442c0abb73699725c219')
ERROR
test_update_aggregate_2 (tests.test_repo.TestRepo) ... [33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmp55364pvctest_repo/remote1/.git/
[master (root-commit) 1b02e6c] initial commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked
Cloning into 'remote2'...
remote: Enumerating objects: 3, done.[K
remote: Counting objects:  33% (1/3)[K
remote: Counting objects:  66% (2/3)[K
remote: Counting objects: 100% (3/3)[K
remote: Counting objects: 100% (3/3), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Receiving objects:  33% (1/3)
Receiving objects:  66% (2/3)
Receiving objects: 100% (3/3)
Receiving objects: 100% (3/3), done.
[master 02e46d4] last commit
 1 file changed, 1 insertion(+), 1 deletion(-)
[master 15f3aab] new commit
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
Switched to a new branch 'b2'
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m173[0m Start aggregation of /build/tmp55364pvctest_repo/dst
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.init_repository()[30m[2m[1m:[0m[36m196[0m Init empty git repository in /build/tmp55364pvctest_repo/dst
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ['git', 'init', '/build/tmp55364pvctest_repo/dst']
[33mhint: Using 'master' as the name for the initial branch. This default branch name[m
[33mhint: is subject to change. To configure the initial branch name to use in all[m
[33mhint: of your new repositories, which will suppress this warning, call:[m
[33mhint: [m
[33mhint: 	git config --global init.defaultBranch <name>[m
[33mhint: [m
[33mhint: Names commonly chosen instead of 'master' are 'main', 'trunk' and[m
[33mhint: 'development'. The just-created branch can be renamed via this command:[m
[33mhint: [m
[33mhint: 	git branch -m <name>[m
Initialized empty Git repository in /build/tmp55364pvctest_repo/dst/.git/
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._switch_to_branch()[30m[2m[1m:[0m[36m251[0m Switch to branch agg
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ['git', 'checkout', '-B', 'agg']
Switched to a new branch 'agg'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote r1 <file:///build/tmp55364pvctest_repo/remote1>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ['git', 'remote', 'add', 'r1', 'file:///build/tmp55364pvctest_repo/remote1']
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m302[0m Adding remote r2 <file:///build/tmp55364pvctest_repo/remote2>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ['git', 'remote', 'add', 'r2', 'file:///build/tmp55364pvctest_repo/remote2']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.fetch()[30m[2m[1m:[0m[36m201[0m Fetching required remotes
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ('git', 'fetch', 'r1')
remote: Enumerating objects: 6, done.[K
remote: Counting objects:  16% (1/6)[K
remote: Counting objects:  33% (2/6)[K
remote: Counting objects:  50% (3/6)[K
remote: Counting objects:  66% (4/6)[K
remote: Counting objects:  83% (5/6)[K
remote: Counting objects: 100% (6/6)[K
remote: Counting objects: 100% (6/6), done.[K
remote: Compressing objects:  50% (1/2)[K
remote: Compressing objects: 100% (2/2)[K
remote: Compressing objects: 100% (2/2), done.[K
remote: Total 6 (delta 0), reused 0 (delta 0), pack-reused 0[K
Unpacking objects:  16% (1/6)
Unpacking objects:  33% (2/6)
Unpacking objects:  50% (3/6)
Unpacking objects:  66% (4/6)
Unpacking objects:  83% (5/6)
Unpacking objects: 100% (6/6)
Unpacking objects: 100% (6/6), 388 bytes | 388.00 KiB/s, done.
From file:///build/tmp55364pvctest_repo/remote1
 * [new branch]      master     -> r1/master
 * [new tag]         tag1       -> tag1
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ('git', 'fetch', 'r2')
remote: Enumerating objects: 4, done.[K
remote: Counting objects:  25% (1/4)[K
remote: Counting objects:  50% (2/4)[K
remote: Counting objects:  75% (3/4)[K
remote: Counting objects: 100% (4/4)[K
remote: Counting objects: 100% (4/4), done.[K
remote: Compressing objects:  50% (1/2)[K
remote: Compressing objects: 100% (2/2)[K
remote: Compressing objects: 100% (2/2), done.[K
remote: Total 3 (delta 0), reused 0 (delta 0), pack-reused 0[K
Unpacking objects:  33% (1/3)
Unpacking objects:  66% (2/3)
Unpacking objects: 100% (3/3)
Unpacking objects: 100% (3/3), 242 bytes | 242.00 KiB/s, done.
From file:///build/tmp55364pvctest_repo/remote2
 * [new branch]      b2         -> r2/b2
 * [new branch]      master     -> r2/master
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r1, b'1b02e6c20a3c9ca40ae31d6cc40236fb1ede719e'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ('git', 'pull', '--no-edit', 'r1', b'1b02e6c20a3c9ca40ae31d6cc40236fb1ede719e')
From file:///build/tmp55364pvctest_repo/remote1
 * branch            1b02e6c20a3c9ca40ae31d6cc40236fb1ede719e -> FETCH_HEAD
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r2, b'15f3aab465301f1efe54f13b66976859f7a0d533'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ('git', 'pull', '--no-edit', 'r2', b'15f3aab465301f1efe54f13b66976859f7a0d533')
From file:///build/tmp55364pvctest_repo/remote2
 * branch            15f3aab465301f1efe54f13b66976859f7a0d533 -> FETCH_HEAD
Updating 1b02e6c..15f3aab
Fast-forward
 tracked2 | 1 [32m+[m
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._execute_shell_command_after()[30m[2m[1m:[0m[36m255[0m Execute shell after commands
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m193[0m End aggregation of /build/tmp55364pvctest_repo/dst
[master 4ad41e7] new file on remote1
 1 file changed, 1 insertion(+)
 create mode 100644 tracked_new
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m173[0m Start aggregation of /build/tmp55364pvctest_repo/dst
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._switch_to_branch()[30m[2m[1m:[0m[36m251[0m Switch to branch agg
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ['git', 'checkout', '-B', 'agg']
Reset branch 'agg'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m299[0m Remote already exists r1 <file:///build/tmp55364pvctest_repo/remote1>
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ['git', 'remote', '-v']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._set_remote()[30m[2m[1m:[0m[36m299[0m Remote already exists r2 <file:///build/tmp55364pvctest_repo/remote2>
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.fetch()[30m[2m[1m:[0m[36m201[0m Fetching required remotes
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ('git', 'fetch', 'r1')
remote: Enumerating objects: 3, done.[K
remote: Counting objects:  33% (1/3)[K
remote: Counting objects:  66% (2/3)[K
remote: Counting objects: 100% (3/3)[K
remote: Counting objects: 100% (3/3), done.[K
remote: Compressing objects:  50% (1/2)[K
remote: Compressing objects: 100% (2/2)[K
remote: Compressing objects: 100% (2/2), done.[K
remote: Total 2 (delta 0), reused 0 (delta 0), pack-reused 0[K
Unpacking objects:  50% (1/2)
Unpacking objects: 100% (2/2)
Unpacking objects: 100% (2/2), 216 bytes | 216.00 KiB/s, done.
From file:///build/tmp55364pvctest_repo/remote1
   02e46d4..4ad41e7  master     -> r1/master
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ('git', 'fetch', 'r2')
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._check_status()[30m[2m[1m:[0m[36m216[0m Checking repo status
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ['git', 'status', '--porcelain']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._reset_to()[30m[2m[1m:[0m[36m237[0m Reset branch to r1 b'1b02e6c20a3c9ca40ae31d6cc40236fb1ede719e'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ['git', 'ls-remote', 'r1', b'1b02e6c20a3c9ca40ae31d6cc40236fb1ede719e']
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ['git', 'reset', '--hard', b'1b02e6c20a3c9ca40ae31d6cc40236fb1ede719e']
HEAD is now at 1b02e6c initial commit
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ['git', 'clean', '-ffd']
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._merge()[30m[2m[1m:[0m[36m260[0m Pull r2, b'15f3aab465301f1efe54f13b66976859f7a0d533'
[0m[34m[1m(D)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.log_call()[30m[2m[1m:[0m[36m158[0m /build/tmp55364pvctest_repo/dst> call ('git', 'pull', '--no-edit', 'r2', b'15f3aab465301f1efe54f13b66976859f7a0d533')
From file:///build/tmp55364pvctest_repo/remote2
 * branch            15f3aab465301f1efe54f13b66976859f7a0d533 -> FETCH_HEAD
Updating 1b02e6c..15f3aab
Fast-forward
 tracked2 | 1 [32m+[m
 1 file changed, 1 insertion(+)
 create mode 100644 tracked2
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo._execute_shell_command_after()[30m[2m[1m:[0m[36m255[0m Execute shell after commands
[0m[32m[1m(I)[0m [[30m[2m[1m02:38:36[39m[0m] [37m[2m[1mgit_aggregator.repo[39m[0m  [34m[2m[1mMainThread [39m[0m [32m[1mrepo.aggregate()[30m[2m[1m:[0m[36m193[0m End aggregation of /build/tmp55364pvctest_repo/dst
ok

======================================================================
ERROR: test_depth (tests.test_repo.TestRepo)
Ensure `depth` is used correctly.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/git-aggregator-1.8.1/tests/test_repo.py", line 302, in test_depth
    repo.aggregate()
  File "/build/git-aggregator-1.8.1/git_aggregator/repo.py", line 191, in aggregate
    self._merge(merge)
  File "/build/git-aggregator-1.8.1/git_aggregator/repo.py", line 270, in _merge
    self.log_call(cmd, cwd=self.cwd)
  File "/build/git-aggregator-1.8.1/git_aggregator/repo.py", line 160, in log_call
    ret = callwith(cmd, **kw)
  File "/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/subprocess.py", line 373, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '('git', 'pull', '--no-edit', '--depth', '2', 'r2', 'b2')' returned non-zero exit status 128.

======================================================================
ERROR: test_update_aggregate (tests.test_repo.TestRepo)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/git-aggregator-1.8.1/tests/test_repo.py", line 179, in test_update_aggregate
    repo.aggregate()
  File "/build/git-aggregator-1.8.1/git_aggregator/repo.py", line 191, in aggregate
    self._merge(merge)
  File "/build/git-aggregator-1.8.1/git_aggregator/repo.py", line 270, in _merge
    self.log_call(cmd, cwd=self.cwd)
  File "/build/git-aggregator-1.8.1/git_aggregator/repo.py", line 160, in log_call
    ret = callwith(cmd, **kw)
  File "/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6/lib/python3.9/subprocess.py", line 373, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '('git', 'pull', '--no-edit', 'r2', b'1b1b8f0af9f29f1b2a58442c0abb73699725c219')' returned non-zero exit status 128.

----------------------------------------------------------------------
Ran 24 tests in 0.986s

FAILED (errors=2)
Test failed: <unittest.runner.TextTestResult run=24 errors=2 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=24 errors=2 failures=0>
```
