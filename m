From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: add missing tools
Date: Sun, 31 May 2020 15:53:15 +0000
Message-ID: <89195.r421506564@nixpkgs.nixlore.dev>
In-Reply-To: <89195@nixpkgs.nixlore.dev>
References: <89195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89195#pullrequestreview-421506564
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are failing for me like this:
```
diffoscope> =================================== FAILURES ===================================
diffoscope> _________________________________ test_content _________________________________
diffoscope> differences = [<Difference dir -- dir [<Difference stat {} -- stat {} []>, <Difference text -- text [<Difference stat {} -- stat {} []>]>, <Difference stat {} -- stat {} []>]>]
diffoscope>     def test_content(differences):
diffoscope>         assert differences[0].source1 == 'dir'
diffoscope> >       assert differences[0].details[0].source1 == 'text'
diffoscope> E       AssertionError: assert 'stat {}' == 'text'
diffoscope> E         - stat {}
diffoscope> E         + text
diffoscope> tests/comparators/test_directory.py:71: AssertionError
diffoscope> ============= 1 failed, 344 passed, 98 skipped in 83.97s (0:01:23) =============
diffoscope> builder for '/nix/store/7gnvgnbj2qs3k2792x69k9fss6f4jv2i-diffoscope-144.drv' failed with exit code 1

```
