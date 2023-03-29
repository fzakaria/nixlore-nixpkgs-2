From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psautohint: Disable flaky test_hashmap_old_version test
Date: Wed, 29 Mar 2023 13:28:59 +0000
Message-ID: <222731.c1488615297@nixpkgs.nixlore.dev>
In-Reply-To: <222731@nixpkgs.nixlore.dev>
References: <222731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222731#issuecomment-1488615297
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't repro no_version either, but figured it'd be safer to disable it
as well since upstream mentioned it's also flaky under the same conditions

On Wed, Mar 29, 2023 at 9:27 AM Artturi ***@***.***> wrote:

> ***@***.**** approved this pull request.
>
> can't repro with 24 cores but with --cores 1 the failure of
> test_hashmap_old_version reproduces basically everytime
>
> repeat 10 nix build ".#python3Packages.psautohint" --rebuild --cores 1
>
> python3.10-psautohint> [gw0] [ 63%] FAILED tests/integration/test_hint.py::test_hashmap_old_version
> python3.10-psautohint> =================================== FAILURES ===================================
> python3.10-psautohint> ___________________________ test_hashmap_old_version ___________________________
> python3.10-psautohint> [gw0] linux -- Python 3.10.10 /nix/store/0n4y44dnaxafqs7cg625aldrb152x7bx-python3-3.10.10/bin/python3.10
> python3.10-psautohint> tmpdir = local('/build/pytest-of-nixbld/pytest-0/popen-gw0/test_hashmap_old_version0')
> python3.10-psautohint> caplog = <_pytest.logging.LogCaptureFixture object at 0x7ffff46e1cc0>
> python3.10-psautohint>     def test_hashmap_old_version(tmpdir, caplog):
> python3.10-psautohint>         caplog.set_level(logging.INFO)
> python3.10-psautohint>         path = "%s/dummy/hashmap_old_version.ufo" % DATA_DIR
> python3.10-psautohint>         out = str(tmpdir / basename(path)) + ".out"
> python3.10-psautohint>         options = Options(path, out)
> python3.10-psautohint>         hintFiles(options)
> python3.10-psautohint>         msgs = [r.getMessage() for r in caplog.records]
> python3.10-psautohint> >       assert "Updating hash map: was older version" in msgs
> python3.10-psautohint> E       AssertionError: assert 'Updating hash map: was older version' in ['Hinting font tests/integration/data/dummy/hashmap_old_version.ufo. Start time: Wed Mar 29 13:24:51 2023.', 'Done wi
> th font tests/integration/data/dummy/hashmap_old_version.ufo. End time: Wed Mar 29 13:24:51 2023.']
> python3.10-psautohint> tests/integration/test_hint.py:293: AssertionError
>
> couldn't repro the no_version
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/222731#pullrequestreview-1363105788>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAA37TSH3DG6FEGVBK4A4YTW6Q2EHANCNFSM6AAAAAAWFHQFSY>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
