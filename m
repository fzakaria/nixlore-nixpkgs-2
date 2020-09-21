From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clifford: fix tests
Date: Mon, 21 Sep 2020 18:38:25 +0000
Message-ID: <98404.c696296129@nixpkgs.nixlore.dev>
In-Reply-To: <98404@nixpkgs.nixlore.dev>
References: <98404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98404#issuecomment-696296129
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Test failure on macos 10.14 for me with python 3.8:
> 
> ```
> ============================= test session starts ==============================
> platform darwin -- Python 3.8.5, pytest-5.4.3, py-1.9.0, pluggy-0.13.1
> benchmark: 3.2.2 (defaults: timer=time.perf_counter disable_gc=False min_rounds=5 min_time=0.000005 max_time=1.0 calibration_precision=10 warmup=False warmup_iterations=100000)
> rootdir: /private/tmp/nix-build-python3.8-clifford-1.3.1.drv-0/clifford-1.3.1, inifile: setup.cfg
> plugins: benchmark-3.2.2
> collected 432 items / 47 deselected / 385 selected
> 
> clifford/test/test_algebra_initialisation.py sssssss                     [  1%]
> clifford/test/test_aliases.py .........                                  [  4%]
> clifford/test/test_bit_helpers.py ..                                     [  4%]
> clifford/test/test_cga.py .......x.......xx....x/nix/store/kld0w0jn0iq86h0n5vnvbza3lkqrq1fk-pytest-check-hook/nix-support/setup-hook: line 40: 41866 Abort trap: 6           /nix/store/cp9nlaz4a24n8sp9f738ngdnrd19s4rp-python3-3.8.5/bin/python3.8 -m pytest -k "not test_iterative_model_match and not test_estimate_rotor and not test_estimate_motor and not test_array_control and not test_clustering and not test_write_and_read and not test_assign_objects_to_objects and not test_general_logarithm_conformal and not test_get_properties_of_sphere and not test_get_midpoint_between_lines" --pyargs clifford --benchmark-skip -m 'not veryslow'
> ```

Strange @risicle, can replicate. investigating.
