From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python38Packages.PyICU: 2.7.4 -> 2.8
Date: Sat, 30 Oct 2021 16:35:15 +0000
Message-ID: <143838.r793587170@nixpkgs.nixlore.dev>
In-Reply-To: <143838@nixpkgs.nixlore.dev>
References: <143838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143838#pullrequestreview-793587170
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regressions with normality tests, they look legitimate
```
https://github.com/NixOS/nixpkgs/pull/143838

6 packages failed to build:
python38Packages.fingerprints python38Packages.normality python38Packages.scancode-toolkit python39Packages.fingerprints python39Packages.normality python39Packages.scancode-toolkit

6 packages built:
gramps python38Packages.PyICU python38Packages.slob python39Packages.PyICU python39Packages.slob xdxf2slob
```
Upgrading normality to 2.2.3 doesn't help
```
__________________________ NormalityTest.test_german ___________________________

self = <tests.test_normality.NormalityTest testMethod=test_german>

    def test_german(self):
        text = u"Häschen Spaß"
>       self.assertEqual("Haschen Spass", ascii_text(text))
E       AssertionError: 'Haschen Spass' != 'Haschen Spa<-ss->'
E       - Haschen Spass
E       + Haschen Spa<-ss->
E       ?            ++  ++

tests/test_normality.py:48: AssertionErro
```
