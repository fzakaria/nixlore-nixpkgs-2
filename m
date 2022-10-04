From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: relax protobuf version
Date: Tue, 04 Oct 2022 13:59:26 +0000
Message-ID: <194351.c1267052005@nixpkgs.nixlore.dev>
In-Reply-To: <194351@nixpkgs.nixlore.dev>
References: <194351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194351#issuecomment-1267052005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=================================== FAILURES ===================================
_______________________ test_controller_info_actualized ________________________
    def test_controller_info_actualized():
        # Check that the num_threads attribute reflects the actual state of the threadpools
        controller = ThreadpoolController()
        original_info = controller.info()
    
        with threadpool_limits(limits=1):
            assert all(
                lib_controller.num_threads == 1
                for lib_controller in controller.lib_controllers
            )
    
>       assert controller.info() == original_info
E       AssertionError: assert [{'filepath':...ds': 64, ...}] == [{'filepath':...ds': 64, ...}]
E         At index 0 diff: {'user_api': 'openmp', 'internal_api': 'openmp', 'prefix': 'libgomp', 'filepath': '/nix/store/kdkv4hvfjl1y7ns4brfp9yk6xv5sqr86-gfortran-9.5.0-lib/lib/libgomp.so.1.0.0', 'version': None, 'num_threads': 64} != {'user_api': 'openmp', 'internal_api': 'openmp', 'prefix': 'libgomp', 'filepath': '/nix/store/kdkv4hvfjl1y7ns4brfp9yk6xv5sqr86-gfortran-9.5.0-lib/lib/libgomp.so.1.0.0', 'version': None, 'num_threads': 80}
E         Use -v to get more diff
tests/test_threadpoolctl.py:75: AssertionError
________________________ test_command_line_command_flag ________________________
    def test_command_line_command_flag():
        pytest.importorskip("numpy")
        output = subprocess.check_output(
            [sys.executable, "-m", "threadpoolctl", "-c", "import numpy"]
        )
        cli_info = json.loads(output.decode("utf-8"))
    
        this_process_info = threadpool_info()
        for lib_info in cli_info:
>           assert lib_info in this_process_info
E           AssertionError: assert {'filepath': '/nix/store/kdkv4hvfjl1y7ns4brfp9yk6xv5sqr86-gfortran-9.5.0-lib/lib/libgomp.so.1.0.0', 'internal_api': 'openmp', 'num_threads': 80, 'prefix': 'libgomp', ...} in [{'filepath': '/nix/store/kdkv4hvfjl1y7ns4brfp9yk6xv5sqr86-gfortran-9.5.0-lib/lib/libgomp.so.1.0.0', 'internal_api': '...jy2klbnxp7qaqrh368l5-openblas-0.3.20/lib/libopenblasp-r0.3.20.so', 'internal_api': 'openblas', 'num_threads': 64, ...}]
tests/test_threadpoolctl.py:547: AssertionError
________________________ test_command_line_import_flag _________________________
    @pytest.mark.skipif(
        sys.version_info < (3, 7), reason="need recent subprocess.run options"
    )
    def test_command_line_import_flag():
        result = subprocess.run(
            [
                sys.executable,
                "-m",
                "threadpoolctl",
                "-i",
                "numpy",
                "scipy.linalg",
                "invalid_package",
                "numpy.invalid_sumodule",
            ],
            capture_output=True,
            check=True,
            encoding="utf-8",
        )
        cli_info = json.loads(result.stdout)
    
        this_process_info = threadpool_info()
        for lib_info in cli_info:
>           assert lib_info in this_process_info
E           AssertionError: assert {'filepath': '/nix/store/kdkv4hvfjl1y7ns4brfp9yk6xv5sqr86-gfortran-9.5.0-lib/lib/libgomp.so.1.0.0', 'internal_api': 'openmp', 'num_threads': 80, 'prefix': 'libgomp', ...} in [{'filepath': '/nix/store/kdkv4hvfjl1y7ns4brfp9yk6xv5sqr86-gfortran-9.5.0-lib/lib/libgomp.so.1.0.0', 'internal_api': '...jy2klbnxp7qaqrh368l5-openblas-0.3.20/lib/libopenblasp-r0.3.20.so', 'internal_api': 'openblas', 'num_threads': 64, ...}]
```
