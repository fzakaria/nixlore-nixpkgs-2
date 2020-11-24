From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcm2niix: 1.0.20200331 -> 1.0.20210317
Date: Tue, 24 Nov 2020 20:54:21 +0000
Message-ID: <103381.c733227630@nixpkgs.nixlore.dev>
In-Reply-To: <103381@nixpkgs.nixlore.dev>
References: <103381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103381#issuecomment-733227630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 103381` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python37Packages.heudiconv

  1 package built:

- dcm2niix

heudiconv
```
=================================== FAILURES ===================================
_ test_scans_keys_reproin[--files /build/heudiconv-0.8.0/heudiconv/tests/data] _
heudiconv/tests/test_heuristics.py:106: in test_scans_keys_reproin
    runner(args.split())
heudiconv/cli/run.py:134: in main
    process_args(args)
heudiconv/cli/run.py:352: in process_args
    grouping=args.grouping,)
heudiconv/convert.py:211: in prep_conversion
    dcmconfig=dcmconfig,)
heudiconv/convert.py:303: in convert
    bids_options, tmpdir, dcmconfig)
heudiconv/convert.py:454: in nipype_convert
    eg = convertnode.run()
/nix/store/dhfx9fxgwcqnzy0042sdlyif3qkxvd9v-python3.7-nipype-1.5.1/lib/python3.7/site-packages/nipype/pipeline/engine/nodes.py:516: in run
    result = self._run_interface(execute=True)
/nix/store/dhfx9fxgwcqnzy0042sdlyif3qkxvd9v-python3.7-nipype-1.5.1/lib/python3.7/site-packages/nipype/pipeline/engine/nodes.py:635: in _run_interface
    return self._run_command(execute)
/nix/store/dhfx9fxgwcqnzy0042sdlyif3qkxvd9v-python3.7-nipype-1.5.1/lib/python3.7/site-packages/nipype/pipeline/engine/nodes.py:741: in _run_command
    result = self._interface.run(cwd=outdir)
/nix/store/dhfx9fxgwcqnzy0042sdlyif3qkxvd9v-python3.7-nipype-1.5.1/lib/python3.7/site-packages/nipype/interfaces/base/core.py:419: in run
    runtime = self._run_interface(runtime)
/nix/store/dhfx9fxgwcqnzy0042sdlyif3qkxvd9v-python3.7-nipype-1.5.1/lib/python3.7/site-packages/nipype/interfaces/dcm2nii.py:445: in _run_interface
    runtime, correct_return_codes=(0, 1,)
/nix/store/dhfx9fxgwcqnzy0042sdlyif3qkxvd9v-python3.7-nipype-1.5.1/lib/python3.7/site-packages/nipype/interfaces/base/core.py:814: in _run_interface
    self.raise_exception(runtime)
/nix/store/dhfx9fxgwcqnzy0042sdlyif3qkxvd9v-python3.7-nipype-1.5.1/lib/python3.7/site-packages/nipype/interfaces/base/core.py:745: in raise_exception
    ).format(**runtime.dictcopy())
E   RuntimeError: Command:
E   dcm2niix -b y -z y -x n -t n -m n -f /build/pytest-of-nixbld/pytest-0/test_scans_keys_reproin___file0/Halchenko/Yarik/950_bids_test4/sub-phantom1sid1/ses-localizer/fmap/sub-phantom1sid1_ses-localizer_acq-3mm_phasediff -o . -s n -v n /build/dcm2niixkrh4ydht/convert
E   Standard output:
E
E   Standard error:
E
E   Return code: -11
```
