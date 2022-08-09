From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-08-06
Date: Tue, 09 Aug 2022 21:05:05 +0000
Message-ID: <185426.c1209895492@nixpkgs.nixlore.dev>
In-Reply-To: <185426@nixpkgs.nixlore.dev>
References: <185426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185426#issuecomment-1209895492
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The IPython failure:
```
=================================== FAILURES ===================================
_______________________ test_pprint_heap_allocated_type ________________________

    def test_pprint_heap_allocated_type():
        """
        Test that pprint works for heap allocated types.
        """
        module_name = "xxlimited" if sys.version_info < (3, 10) else "xxlimited_35"
        xxlimited = pytest.importorskip(module_name)
        output = pretty.pretty(xxlimited.Null)
>       assert output == "xxlimited.Null"
E       AssertionError: assert 'xxlimited_35.Null' == 'xxlimited.Null'
E         - xxlimited.Null
E         + xxlimited_35.Null
E         ?          +++

IPython/lib/tests/test_pretty.py:146: AssertionError
```
Given the `if sys.version_info < (3, 10)` I'd say this test started failing when python-3.10 was made the default. Disable test?
