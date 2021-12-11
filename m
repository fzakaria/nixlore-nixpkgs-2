From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgpdump: 0.33 -> 0.34
Date: Sat, 11 Dec 2021 10:37:32 +0000
Message-ID: <149700.c991592708@nixpkgs.nixlore.dev>
In-Reply-To: <149700@nixpkgs.nixlore.dev>
References: <149700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149700#issuecomment-991592708
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this change broke `diffoscope` testsuite: https://hydra.nixos.org/build/161184989
```
signed_differences = [<Difference pgpdump -- pgpdump []>, <Difference test1.tar -- test2.tar [<Difference file list -- file list []>, <Difference dir/text -- dir/text []>, <Difference dir/link -- dir/link []>]>]

    @skip_unless_tools_exist("pgpdump")
    def test_signed_diff(signed_differences):
>       assert_diff(signed_differences[0], "pgp_signed_expected_diff")

tests/comparators/test_pgp.py:84: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

difference = <Difference pgpdump -- pgpdump []>
filename = 'pgp_signed_expected_diff'

    def assert_diff(difference, filename):
        # Assign seen and expected values to local variables to improve contextual
        # information in failed tests.
        seen = difference.unified_diff
        expected = get_data(filename)
>       assert seen == expected
E       AssertionError

tests/utils/data.py:64: AssertionError
```
Bisect points at `pgpdump: 0.33 -> 0.34`, 816d311bd0710d046ee9ebc41610e664519712e9
