From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rich: 12.4.4 -> 12.5.1
Date: Thu, 14 Jul 2022 18:48:38 +0000
Message-ID: <181182.c1184784291@nixpkgs.nixlore.dev>
In-Reply-To: <181182@nixpkgs.nixlore.dev>
References: <181182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181182#issuecomment-1184784291
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15, this seems to break `enrich`:
```
============================= test session starts ==============================
platform darwin -- Python 3.9.13, pytest-7.1.1, pluggy-1.0.0
rootdir: /private/tmp/nix-build-python3.9-enrich-1.2.7.drv-0/enrich-1.2.7, configfile: setup.cfg, testpaths: src
plugins: mock-3.8.1
collected 9 items                                                              

src/enrich/test/test_console.py F.......                                 [ 88%]
src/enrich/test/test_logging.py .                                        [100%]

=================================== FAILURES ===================================
_____________________________ test_rich_console_ex _____________________________

    def test_rich_console_ex() -> None:
        """Validate that ConsoleEx can capture output from print() calls."""
        console = Console(record=True, redirect=True)
        console.print("alpha")
        print("beta")
        sys.stdout.write("gamma\n")
        sys.stderr.write("delta\n")
        # While not supposed to happen we want to be sure that this will not raise
        # an exception. Some libraries may still sometimes send bytes to the
        # streams, notable example being click.
        # sys.stdout.write(b"epsilon\n")  # type: ignore
        text = console.export_text()
>       assert text == "alpha\nbeta\ngamma\ndelta\n"
E       AssertionError: assert 'alpha\nbeta\...elta\ndelta\n' == 'alpha\nbeta\ngamma\ndelta\n'
E           alpha
E           beta
E         + beta
E         + gamma
E           gamma
E           delta
E         + delta

src/enrich/test/test_console.py:23: AssertionError
----------------------------- Captured stdout call -----------------------------
alpha
beta
gamma
delta
============================= slowest 10 durations =============================

(10 durations < 3s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED src/enrich/test/test_console.py::test_rich_console_ex - AssertionError...
========================= 1 failed, 8 passed in 0.23s ==========================
```
(cherry-picked to master for testing)
