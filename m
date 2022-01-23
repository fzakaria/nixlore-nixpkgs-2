From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python unstable 2022-01-13
Date: Sun, 23 Jan 2022 17:49:17 +0000
Message-ID: <154969.c1019533760@nixpkgs.nixlore.dev>
In-Reply-To: <154969@nixpkgs.nixlore.dev>
References: <154969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154969#issuecomment-1019533760
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says c4f55d19c912dad0bbe4695869d155ddd70a2637 `python3Packages.fonttools: 4.26.2 -> 4.28.5` broke `python3Packages.afdko` tests in `staging`:
```
$ nix build -f . python3Packages.afdko
...
python3.9-afdko> tests/ttxn_test.py FFFFFFFFFFFFF                                         [ 73%]
...
python3.9-afdko> =================================== FAILURES ===================================
python3.9-afdko> ___________ test_dump[args0-SourceSansPro-Black_subset.otf-OTF.ttx] ____________
python3.9-afdko> args = [], font_filename = 'SourceSansPro-Black_subset.otf'
python3.9-afdko> exp_filename = 'OTF.ttx'
python3.9-afdko>     @pytest.mark.parametrize('args, font_filename, exp_filename', [
python3.9-afdko>         ([], OTF_FONT, 'OTF.ttx'),
python3.9-afdko>         ([], TTF_FONT, 'TTF.ttx'),
python3.9-afdko>         (['nh'], OTF_FONT, 'OTF_no_hints.ttx'),
python3.9-afdko>         (['tGPOS'], OTF_FONT, 'OTF_GPOS_only.ttx'),
python3.9-afdko>         (['tGSUB'], OTF_FONT, 'OTF_GSUB_only.ttx'),
python3.9-afdko>         (['tGPOS'], OTF2_FONT, 'OTF2_GPOS_only.ttx'),
python3.9-afdko>         (['tGSUB'], OTF2_FONT, 'OTF2_GSUB_only.ttx'),
python3.9-afdko>         (['tGPOS'], OTF3_FONT, 'OTF3_GPOS_only.ttx'),
python3.9-afdko>         (['tGSUB'], OTF3_FONT, 'OTF3_GSUB_only.ttx'),
python3.9-afdko>         (['tGPOS'], TTF2_FONT, 'TTF2_GPOS_only.ttx'),
python3.9-afdko>         (['tGSUB'], TTF2_FONT, 'TTF2_GSUB_only.ttx'),
python3.9-afdko>         (['tGPOS', 'se'], TTF3_FONT, 'TTF3_GPOS_only.ttx'),
python3.9-afdko>         (['tGSUB', 'se'], TTF3_FONT, 'TTF3_GSUB_only.ttx'),
python3.9-afdko>     ])
python3.9-afdko>     def test_dump(args, font_filename, exp_filename):
python3.9-afdko>         save_path = tempfile.mkstemp()[1]
python3.9-afdko> >       runner(['-t', TOOL, '-f', font_filename, '-o',
python3.9-afdko>                 f'o{save_path}'] + args)
python3.9-afdko> tests/ttxn_test.py:39:
python3.9-afdko> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.9-afdko> tests/runner.py:259: in main
python3.9-afdko>     return run_tool(opts)
python3.9-afdko> tests/runner.py:107: in run_tool
python3.9-afdko>     return subprocess.check_call(args, timeout=TIMEOUT)
python3.9-afdko> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.9-afdko> popenargs = (['ttxn', '-o/build/tmp1ws_e4mg', '/build/afdko-3.7.1/tests/ttxn_data/input/SourceSansPro-Black_subset.otf'],)
python3.9-afdko> kwargs = {'timeout': 240}, retcode = 1
python3.9-afdko> cmd = ['ttxn', '-o/build/tmp1ws_e4mg', '/build/afdko-3.7.1/tests/ttxn_data/input/SourceSansPro-Black_subset.otf']
python3.9-afdko>     def check_call(*popenargs, **kwargs):
python3.9-afdko>         """Run command with arguments.  Wait for command to complete.  If
python3.9-afdko>         the exit code was zero then return, otherwise raise
python3.9-afdko>         CalledProcessError.  The CalledProcessError object will have the
python3.9-afdko>         return code in the returncode attribute.
python3.9-afdko>         The arguments are the same as for the call function.  Example:
python3.9-afdko>         check_call(["ls", "-l"])
python3.9-afdko>         """
python3.9-afdko>         retcode = call(*popenargs, **kwargs)
python3.9-afdko>         if retcode:
python3.9-afdko>             cmd = kwargs.get("args")
python3.9-afdko>             if cmd is None:
python3.9-afdko>                 cmd = popenargs[0]
python3.9-afdko> >           raise CalledProcessError(retcode, cmd)
python3.9-afdko> E           subprocess.CalledProcessError: Command '['ttxn', '-o/build/tmp1ws_e4mg', '/build/afdko-3.7.1/tests/ttxn_data/input/SourceSansPro-Black_subset.otf']' returned non-zero exit status 1.
python3.9-afdko> /nix/store/hxgsg4nn1w47lrbzb20l0b2kzhgi6fmy-python3-3.9.10/lib/python3.9/subprocess.py:373: CalledProcessError
python3.9-afdko> ----------------------------- Captured stderr call -----------------------------
python3.9-afdko> Dumping "/build/afdko-3.7.1/tests/ttxn_data/input/SourceSansPro-Black_subset.otf" to "/build/tmp1ws_e4mg"...
python3.9-afdko> Traceback (most recent call last):
python3.9-afdko>   File "/nix/store/gis1kmb2lk16plkfxsz6jfdhlvl25pxq-python3.9-afdko-3.7.1/bin/.ttxn-wrapped", line 9, in <module>
python3.9-afdko>     sys.exit(main())
python3.9-afdko>   File "/nix/store/gis1kmb2lk16plkfxsz6jfdhlvl25pxq-python3.9-afdko-3.7.1/lib/python3.9/site-packages/afdko/ttxn.py", line 2324, in main
python3.9-afdko>     ttnDump(input_file, output, options, showExtensionFlag,
python3.9-afdko>   File "/nix/store/7688i22zni4pkznasabcc0n7hcsixscv-python3.9-fonttools-4.28.5/lib/python3.9/site-packages/fontTools/misc/loggingTools.py", line 372, in wrapper
python3.9-afdko>     return func(*args, **kwds)
python3.9-afdko>   File "/nix/store/gis1kmb2lk16plkfxsz6jfdhlvl25pxq-python3.9-afdko-3.7.1/lib/python3.9/site-packages/afdko/ttxn.py", line 2120, in ttnDump
python3.9-afdko>     ttf = TTXNTTFont(input_file, 0, allowVID=options.allowVID,
python3.9-afdko> AttributeError: 'Options' object has no attribute 'allowVID'
python3.9-afdko> ERROR: Command '['ttxn', '-o/build/tmp1ws_e4mg', '/build/afdko-3.7.1/tests/ttxn_data/input/SourceSansPro-Black_subset.otf']' returned non-zero exit status 1.
python3.9-afdko> ------------------------------ Captured log call -------------------------------
python3.9-afdko> ERROR    runner:runner.py:112 Command '['ttxn', '-o/build/tmp1ws_e4mg', '/build/afdko-3.7.1/tests/ttxn_data/input/SourceSansPro-Black_subset.otf']' returned non-zero exit status 1.
...
```
