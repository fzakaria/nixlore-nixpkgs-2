From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb: 0.9.0 -> 0.9.1
Date: Wed, 11 Oct 2023 13:31:44 +0000
Message-ID: <260423.c1757708326@nixpkgs.nixlore.dev>
In-Reply-To: <260423@nixpkgs.nixlore.dev>
References: <260423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260423#issuecomment-1757708326
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the extension loading thing perhaps affected me locally when running `nixpkgs-review`
```
error: builder for '/nix/store/lkcxqlnmax4p3rcr8zx59ig11vnfh1rr-python3.11-ibis-framework-6.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED ibis/examples/tests/test_examples.py::test_examples[Tetracycline2] - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='storage.goog...
       > FAILED ibis/examples/tests/test_examples.py::test_examples[Loblolly_raw] - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='storage.goog...
       > FAILED ibis/examples/tests/test_examples.py::test_examples[RatPupWeight] - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='storage.goog...
       > FAILED ibis/examples/tests/test_examples.py::test_examples[survival] - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='storage.goog...
       > FAILED ibis/examples/tests/test_examples.py::test_examples[BOD] - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='storage.goog...
       > FAILED ibis/examples/tests/test_examples.py::test_examples[pitchingLabels] - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='storage.goog...
       > FAILED ibis/examples/tests/test_examples.py::test_examples[USJudgeRatings_raw] - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='storage.goog...
       > ERROR ibis/backends/duckdb/tests/test_register.py::test_s3_403_fallback - SystemExit: 1
       > = 476 failed, 8184 passed, 31 skipped, 1293 xfailed, 1 error in 330.29s (0:05:30) =
       > /nix/store/zv9jfmqy3lwknq5y3mxhp99r9n50ykjl-stdenv-darwin/setup: line 1605: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/lkcxqlnmax4p3rcr8zx59ig11vnfh1rr-python3.11-ibis-framework-6.1.0.drv'.
error: builder for '/nix/store/d8hzr4fjqdpfgkslmd5a258g5wp6r85n-python3.10-ibis-framework-6.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED ibis/examples/tests/test_examples.py::test_examples[immer_raw] - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='storage.goog...
       > FAILED ibis/examples/tests/test_examples.py::test_examples[Phenobarb] - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='storage.goog...
       > FAILED ibis/examples/tests/test_examples.py::test_examples[genotype] - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='storage.goog...
       > FAILED ibis/examples/tests/test_examples.py::test_examples[flchain_raw] - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='storage.goog...
       > FAILED ibis/examples/tests/test_examples.py::test_examples[ToothGrowth] - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='storage.goog...
       > FAILED ibis/examples/tests/test_examples.py::test_examples[wowah_locations_raw] - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='storage.goog...
       > FAILED ibis/backends/duckdb/tests/test_register.py::test_attach_sqlite - duckdb.duckdb.IOException: IO Error: Failed to download extension "sqlite_s...
       > ERROR ibis/backends/duckdb/tests/test_register.py::test_s3_403_fallback - SystemExit: 1
       > = 476 failed, 8176 passed, 31 skipped, 1293 xfailed, 1 error in 345.20s (0:05:45) =
       > /nix/store/zv9jfmqy3lwknq5y3mxhp99r9n50ykjl-stdenv-darwin/setup: line 1605: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/d8hzr4fjqdpfgkslmd5a258g5wp6r85n-python3.10-ibis-framework-6.1.0.drv'.
error: 2 dependencies of derivation '/nix/store/r8jys0wmahp4d0vh946vlwlxz57k9p4d-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/260423

4 packages failed to build:
python310Packages.ibis-framework python310Packages.ibis-framework.dist python311Packages.ibis-framework python311Packages.ibis-framework.dist

16 packages built:
duckdb mycli mycli.dist python310Packages.duckdb python310Packages.duckdb-engine python310Packages.duckdb-engine.dist python310Packages.duckdb.dist python310Packages.sqlglot python310Packages.sqlglot.dist python311Packages.duckdb python311Packages.duckdb-engine python311Packages.duckdb-engine.dist python311Packages.duckdb.dist python311Packages.sqlglot python311Packages.sqlglot.dist sbclPackages.duckdb
```
