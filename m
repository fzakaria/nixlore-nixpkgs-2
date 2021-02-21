From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest: 6.1.2 -> 6.2.2
Date: Sun, 21 Feb 2021 06:02:10 +0000
Message-ID: <113382.c782806002@nixpkgs.nixlore.dev>
In-Reply-To: <113382@nixpkgs.nixlore.dev>
References: <113382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113382#issuecomment-782806002
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113382` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant
```
[davidak@gaming:~/code/nixpkgs]$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr --post-result --token ***** 113382 -p home-assistant"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs staging:refs/nixpkgs-review/0 pull/113382/head:refs/nixpkgs-review/1
$ git worktree add /home/davidak/.cache/nixpkgs-review/pr-113382-3/nixpkgs 047da2538527cf65c8a117ed5d5552bcd819321d
Preparing worktree (detached HEAD 047da253852)
Updating files: 100% (24525/24525), done.
HEAD is now at 047da253852 Merge staging-next into staging
$ git merge --no-commit f90588bb19b0a582f39168b34917a25940789c58
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/davidak/.cache/nixpkgs-review/pr-113382-3/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/6s5j2pj0hdwzy7kdv3k6fhf3d9q89s02-python3.8-pytest-subtests-0.3.2.drv' failed with exit code 1; last 10 log lines:
    /build/pytest-subtests-0.3.2/pytest_subtests.py:133: PytestDeprecationWarning: A private pytest class or function was used.
      fixture = CaptureFixture(FDCapture, self.request)
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =================== 1 passed, 3 skipped, 5 warnings in 0.02s ===================
  =========================== short test summary info ============================
  FAILED tests/test_subtests.py::TestFixture::test_simple_terminal_normal[normal]
  FAILED tests/test_subtests.py::TestFixture::test_simple_terminal_verbose[normal]
  FAILED tests/test_subtests.py::TestFixture::test_skip[normal] - Failed: nomat...
  ============== 3 failed, 9 passed, 5 skipped, 2 xfailed in 1.84s ===============
builder for '/nix/store/d8f2z7i2lsz0npd8alx36vbz154qkd2n-python3.8-SQLAlchemy-1.3.23.drv' failed with exit code 1; last 10 log lines:
  SKIPPED [2] ../../nix/store/wciys08jnj9n0frcy5136qv0lpzbcmwf-python3.8-SQLAlchemy-1.3.23/lib/python3.8/site-packages/sqlalchemy/testing/config.py:172: 'ZooMarkTest' unsupported on any DB implementation 'sqlite(3.34.1)+pysqlite'
  SKIPPED [8] ../../nix/store/wciys08jnj9n0frcy5136qv0lpzbcmwf-python3.8-SQLAlchemy-1.3.23/lib/python3.8/site-packages/sqlalchemy/testing/config.py:172: 'IdentityInsertTest' unsupported on any DB implementation 'sqlite(3.34.1)+pysqlite'
  SKIPPED [1] ../../nix/store/wciys08jnj9n0frcy5136qv0lpzbcmwf-python3.8-SQLAlchemy-1.3.23/lib/python3.8/site-packages/sqlalchemy/testing/config.py:172: 'IdiosyncrasyTest' unsupported on any DB implementation 'sqlite(3.34.1)+pysqlite'
  SKIPPED [9] ../../nix/store/wciys08jnj9n0frcy5136qv0lpzbcmwf-python3.8-SQLAlchemy-1.3.23/lib/python3.8/site-packages/sqlalchemy/testing/config.py:172: 'InsertTest' unsupported on any DB implementation 'sqlite(3.34.1)+pysqlite'
  SKIPPED [8] ../../nix/store/wciys08jnj9n0frcy5136qv0lpzbcmwf-python3.8-SQLAlchemy-1.3.23/lib/python3.8/site-packages/sqlalchemy/testing/config.py:172: 'MatchTest' skipped by full_text_search_missing
  SKIPPED [16] ../../nix/store/wciys08jnj9n0frcy5136qv0lpzbcmwf-python3.8-SQLAlchemy-1.3.23/lib/python3.8/site-packages/sqlalchemy/testing/config.py:172: 'MatchTest' unsupported on any DB implementation 'sqlite(3.34.1)+pysqlite'
  SKIPPED [1] ../../nix/store/wciys08jnj9n0frcy5136qv0lpzbcmwf-python3.8-SQLAlchemy-1.3.23/lib/python3.8/site-packages/sqlalchemy/testing/config.py:172: 'test/aaa_profiling/test_memusage.py::MemUsageWBackendTest_sqlite+pysqlite_3_34_1::test_orm_many_engines (call)' : :memory: connection not suitable here
  SKIPPED [1] ../../nix/store/wciys08jnj9n0frcy5136qv0lpzbcmwf-python3.8-SQLAlchemy-1.3.23/lib/python3.8/site-packages/sqlalchemy/testing/config.py:172: 'test/aaa_profiling/test_memusage.py::MemUsageWBackendTest_sqlite+pysqlite_3_34_1::test_savepoints (call)' : savepoints not supported
  FAILED test/dialect/mssql/test_engine.py::ParseConnectTest::test_pyodbc_extra_connect_azure
  ========== 1 failed, 10311 passed, 1211 skipped in 296.86s (0:04:56) ===========
builder for '/nix/store/pbrgkpqq939p0k1zr54kk1l4rpx48avq-python3.8-hypothesis-5.30.0.drv' failed with exit code 1; last 10 log lines:
  3.30s call     hypothesis-python/tests/cover/test_stateful.py::TestMachineWithConsumingRule::runTest
  3.24s call     hypothesis-python/tests/cover/test_stateful.py::test_multiple_rules_same_func
  3.20s call     hypothesis-python/tests/cover/test_stateful.py::test_can_run_with_no_db
  3.18s call     hypothesis-python/tests/cover/test_stateful.py::TestMachineUsingMultiple::runTest
  3.17s call     hypothesis-python/tests/cover/test_lookup_py38.py::test_layered_optional_key_is_optional
  2.97s call     hypothesis-python/tests/cover/test_lookup_py38.py::test_simple_optional_key_is_optional
  =========================== short test summary info ============================
  FAILED tests/cover/test_unittest.py::test_subTest_no_self[err0] - ValueError:...
  FAILED tests/cover/test_unittest.py::test_subTest_no_self[err1] - ValueError:...
  = 2 failed, 2116 passed, 4 skipped, 2 xfailed, 527 warnings in 607.30s (0:10:07) =
cannot build derivation '/nix/store/d7hicwsvhxc8bp85kf9yr99vaxzbmwwy-python3.8-chardet-3.0.4.drv': 1 dependencies couldn't be built
...
```
I get the same SQLAlchemy issue on staging without this PR.

FAILED test/dialect/mssql/test_engine.py::ParseConnectTest::test_pyodbc_extra_connect_azure
========== 1 failed, 10311 passed, 1211 skipped in 245.41s (0:04:05) ===========

`python38Packages.hypothesis` and `python38Packages.pytest-subtests` build did work on staging(fetched from cache.nixos.org).
