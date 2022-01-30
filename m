From: "boxmein" <boxmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package 'beautifulsoup4' fails to install on macOS
Date: Sun, 30 Jan 2022 17:25:31 +0000
Message-ID: <157424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157424
X-GitHub-Login: boxmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Beautifulsoup4 fails to install due to an error during testing:
```
E           bs4.builder.ParserRejectedMarkup: The markup you provided was rejected by the parser. Trying a different parser or a different encoding may help.
E
E           Original exception(s) from parser:
E            UnicodeDecodeError: 'utf-8' codec can't decode byte 0x91 in position 0: invalid start byte
E            LookupError: unknown encoding: 'b'windows-1252''

bs4/__init__.py:371: ParserRejectedMarkup
_________ LXMLXMLTreeBuilderSmokeTest.test_can_parse_unicode_document __________

self = <bs4.tests.test_lxml.LXMLXMLTreeBuilderSmokeTest testMethod=test_can_parse_unicode_document>

    def test_can_parse_unicode_document(self):
        markup = '<?xml version="1.0" encoding="euc-jp"><root>Sacr\N{LATIN SMALL LETTER E WITH ACUTE} bleu!</root>'
        soup = self.soup(markup)
>       self.assertEqual('Sacr\xe9 bleu!', soup.root.string)
E       AttributeError: 'NoneType' object has no attribute 'string'

bs4/testing.py:1002: AttributeError
=========================== short test summary info ============================
FAILED bs4/tests/test_lxml.py::LXMLTreeBuilderSmokeTest::test_real_hebrew_document
FAILED bs4/tests/test_lxml.py::LXMLTreeBuilderSmokeTest::test_smart_quotes_converted_on_the_way_in
FAILED bs4/tests/test_lxml.py::LXMLXMLTreeBuilderSmokeTest::test_can_parse_unicode_document
======================== 3 failed, 514 passed in 1.76s =========================
builder for '/nix/store/3rg6g9lw2xpls8gyrn5x1bv2bkjdnw64-python3.9-beautifulsoup4-4.10.0.drv' failed with exit code 1
error: build of '/nix/store/3rg6g9lw2xpls8gyrn5x1bv2bkjdnw64-python3.9-beautifulsoup4-4.10.0.drv' failed
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p python39Packages.beautifulsoup4`

### Expected behavior
A clear and concise description of what you expected to happen.

It installs

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.
```
❯ nix doctor
Store uri: daemon

Warning: multiple versions of nix found in PATH.

  /nix/store/c43kyri67ia8mibs0id5ara7gqwlkybf-nix-2.3.16/bin
  /nix/store/ws2zdpdihrp28zf1pxnx1h56r81xay7j-nix-2.3.16/bin

❯ nix --version
nix (Nix) 2.3.16
```
### Notify maintainers

@domenkozar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"darwin, home-manager, nixpkgs-21.11pre326821.509d236edf0"`
 - channels(johannes): `"darwin, home-manager, nixpkgs-22.05pre349720.5efc8ca9542"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157424
