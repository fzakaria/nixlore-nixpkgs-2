From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging regression] python3Packages.afdko: build failure:
Date: Tue, 12 Oct 2021 22:35:07 +0000
Message-ID: <141423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141423
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed as a built failure when tried to build my system against staging:

```
$ nix build -f . python3Packages.afdko
...
=================================== FAILURES ===================================
___________________ test_ufo3_masters[args0-ufo3regular.ufo] ___________________

args = ['_0'], ufo_filename = 'ufo3regular.ufo'

    @pytest.mark.parametrize('args, ufo_filename', [
        (['_0'], 'ufo3regular.ufo'),  # hint/remove overlap/normalize/round
        (['_1'], 'ufo3regular.ufo'),  # for testing instance removal
        (['_2', 'a', 'c', 'n'], 'ufo3medium.ufo'),  # round only
        (['_3', 'a', '=ufo-version', '_2'], 'ufo3semibold.ufo'),  # no hint UFO v2
    ])
    def test_ufo3_masters(args, ufo_filename):
        runner(['-t', TOOL, '-o', 'd',
                f'_{get_input_path("ufo3.designspace")}', 'i'] + args)
        expected_path = _get_output_path(ufo_filename, 'expected_output')
        actual_path = _get_output_path(ufo_filename, 'temp_output')
>       assert differ([expected_path, actual_path])
E       AssertionError: assert False
E        +  where False = differ(['/build/afdko-3.5.1/tests/makeinstancesufo_data/expected_output/ufo3regular.ufo', '/build/afdko-3.5.1/tests/makeinstancesufo_data/temp_output/ufo3regular.ufo'])

tests/makeinstancesufo_test.py:133: AssertionError
----------------------------- Captured stderr call -----------------------------
WARNING:afdko.makeinstancesufo:Instance at index 0 has no 'familyname' attribute.
WARNING:afdko.makeinstancesufo:Instance at index 0 has no 'postscriptfontname' attribute.
WARNING:afdko.makeinstancesufo:Instance at index 0 has no 'stylename' attribute.
```

### Notify maintainers

@sternenseemann 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.afdko
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141423
