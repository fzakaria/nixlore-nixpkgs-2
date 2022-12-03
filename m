From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-22.05] botan2: Fix CVE-2022-43705
Date: Sat, 03 Dec 2022 16:22:41 +0000
Message-ID: <204288.c1336192566@nixpkgs.nixlore.dev>
In-Reply-To: <204288@nixpkgs.nixlore.dev>
References: <204288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204288#issuecomment-1336192566
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release-22.05
```
[...]
botan-aarch64-linux> OCSP request check w/o next_update w/o max_age ran 9 tests all ok
botan-aarch64-linux> OCSP request check w/o next_update with max_age ran 9 tests all ok
botan-aarch64-linux> OCSP request check with next_update w/o max_age ran 12 tests all ok
botan-aarch64-linux> OCSP request check with next_update with max_age ran 12 tests all ok
botan-aarch64-linux> OCSP request encoding ran 3 tests all ok
botan-aarch64-linux> OCSP request softfail check ran 3 tests all ok
botan-aarch64-linux> OCSP response certificate access ran 3 tests all ok
botan-aarch64-linux> OCSP response parsing ran 7 tests all ok
[...]
botan-aarch64-linux> Tests complete ran 2706551 tests in 15.93 sec 10 tests failed
```

this branch
```
[...]
botan-aarch64-linux> OCSP request check w/o next_update w/o max_age ran 9 tests all ok
botan-aarch64-linux> OCSP request check w/o next_update with max_age ran 9 tests all ok
botan-aarch64-linux> OCSP request check with next_update w/o max_age ran 12 tests all ok
botan-aarch64-linux> OCSP request check with next_update with max_age ran 12 tests all ok
botan-aarch64-linux> OCSP request encoding ran 3 tests all ok
botan-aarch64-linux> OCSP request softfail check ran 3 tests all ok
botan-aarch64-linux> OCSP response certificate access ran 3 tests all ok
botan-aarch64-linux> OCSP response parsing ran 7 tests all ok
[...]
botan-aarch64-linux> x509_path_with_ocsp:
botan-aarch64-linux> x509_path_with_ocsp ran 1 tests 1 FAILED
botan-aarch64-linux> Failure 1: Test error Error reading from src/tests/data/x509/ocsp/bdr-ocsp-resp.der
[...]
botan-aarch64-linux> Tests complete ran 2706542 tests in 17.21 sec 11 tests failed
```

Looks like we're missing an artifact.
