From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: init at 4.8.3
Date: Wed, 17 May 2023 14:44:05 +0000
Message-ID: <230596.c1551534320@nixpkgs.nixlore.dev>
In-Reply-To: <230596@nixpkgs.nixlore.dev>
References: <230596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230596#issuecomment-1551534320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one test fails:
```
=================================== FAILURES ===================================
_ test_gather_check_scaled_bounds_less_than_minimum[--no-prefetch---no-linear] _
[gw58] linux -- Python 3.10.11 /nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/bin/python3.10
runtmp = <sourmash_tst_utils.RunnerContext object at 0x7ffbe29cd0f0>
prefetch_gather = '--no-prefetch', linear_gather = '--no-linear'
    def test_gather_check_scaled_bounds_less_than_minimum(runtmp, prefetch_gather, linear_gather):
        testdata_glob = utils.get_test_data('gather/GCF*.sig')
        testdata_sigs = glob.glob(testdata_glob)
    
        query_sig = utils.get_test_data('gather/combined.sig')
    
        with pytest.raises(SourmashCommandFailed):
            runtmp.sourmash('gather', query_sig, prefetch_gather, linear_gather, 'gcf_all', '-k', '21', '--scaled', '50', '--threshold-bp', '50000')
    
>       assert "WARNING: scaled value should be >= 100. Continuing anyway." in runtmp.last_result.err
E       assert 'WARNING: scaled value should be >= 100. Continuing anyway.' in '\r\x1b[Kselecting specified query k=21\n\r\x1b[Kloaded query: -... (k=21, DNA)\n\r\x1b[Kdownsampling query from scale...path.py", line 76, in join\n    a = os.fspath(a)\nTypeError: expected str, bytes or os.PathLike object, not NoneType\n'
E        +  where '\r\x1b[Kselecting specified query k=21\n\r\x1b[Kloaded query: -... (k=21, DNA)\n\r\x1b[Kdownsampling query from scale...path.py", line 76, in join\n    a = os.fspath(a)\nTypeError: expected str, bytes or os.PathLike object, not NoneType\n' = ScriptResults(status=-1, out='', err='\r\x1b[Kselecting specified query k=21\n\r\x1b[Kloaded query: -... (k=21, DNA)\n...ath.py", line 76, in join\n    a = os.fspath(a)\nTypeError: expected str, bytes or os.PathLike object, not NoneType\n').err
E        +    where ScriptResults(status=-1, out='', err='\r\x1b[Kselecting specified query k=21\n\r\x1b[Kloaded query: -... (k=21, DNA)\n...ath.py", line 76, in join\n    a = os.fspath(a)\nTypeError: expected str, bytes or os.PathLike object, not NoneType\n') = <sourmash_tst_utils.RunnerContext object at 0x7ffbe29cd0f0>.last_result
tests/test_sourmash.py:4417: AssertionError
----------------------------- Captured stdout call -----------------------------
running: sourmash in: /build/sourmashtest_33f6e022
arguments ['sourmash', 'gather', '/build/sourmash-4.8.2/tests/test-data/gather/combined.sig', '--no-prefetch', '--no-linear', 'gcf_all', '-k', '21', '--scaled', '50', '--threshold-bp', '50000']
=============================== warnings summary ===============================
```
