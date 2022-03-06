From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] austin: init at version 3.3.0
Date: Sun, 06 Mar 2022 16:22:07 +0000
Message-ID: <162990.c1059992667@nixpkgs.nixlore.dev>
In-Reply-To: <162990@nixpkgs.nixlore.dev>
References: <162990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162990#issuecomment-1059992667
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 162990` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- austin
```
============================= test session starts ==============================
platform linux -- Python 3.10.2, pytest-6.2.5, py-1.11.0, pluggy-1.0.0
rootdir: /build/source
plugins: flaky-3.7.0
collecting ... ^Mcollected 353 items

test/test_accuracy.py ssssssssssssssssss...                              [  5%]
test/test_attach.py ssssssssssssssssssssssssssssssssssssssssssssssssssss [ 20%]
sssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssssss      [ 39%]
test/test_cli.py ....F                                                   [ 41%]
test/test_fork.py ssssssssssssssssss...sssssssssssssssssssssssssssssssss [ 56%]
ssssss...ssssss.ssssss.ssssss.ssssss.ssssss.ssssssssssss..               [ 72%]
test/test_gc.py sss.sss.sss.                                             [ 76%]
test/test_pipe.py ssssss.ssssss.ssssss.ssssss.                           [ 84%]
test/test_valgrind.py ssssssssssssssssssssssssssssssssssssssssssssssssss [ 98%]
ssssss                                                                   [100%]

=================================== FAILURES ===================================
_____________________________ test_cli_permissions _____________________________

    @pytest.mark.skipif(
        platform.system() == "Windows", reason="No permission issues on Windows"
    )
    @no_sudo
    def test_cli_permissions():
        with run_python("3", target("sleepy.py")) as p:
            result = austin("-i", "1ms", "-p", str(p.pid))
>           assert result.returncode == 37, result.stderr
E           AssertionError:               _   _
E              __ _ _  _ __| |_(_)_ _
E             / _` | || (_-<  _| | ' \
E             \__,_|\_,_/__/\__|_|_||_| 3.3.0
E
E             🐍 Python version: 3.10.0
E
E             Statistics
E             ⌛ Sampling duration : 1.76 s
E             ⏱️  Frame sampling (min/avg/max) : 10/33/512 μs
E             🐢 Long sampling rate : 0/1583 (0.00 %) samples took longer than the sampling interval to collect
E             💀 Error rate : 0/1583 (0.00 %) invalid samples
E
E           assert 0 == 37
E            +  where 0 = CompletedProcess(args=['src/austin', '-i', '1ms', '-p', '1820'], returncode=0, stdout='# austin: 3.3.0\n# interval: 10...r than the sampling interval to collect\n💀 Error rate : \x1b[1m0/1583\x1b[0m (\x1b[1m0.00 %\x1b[0m) invalid samples\n").returncode

test/test_cli.py:73: AssertionError
===Flaky Test Report===

test_accuracy_fast_recursive[3.10-heap0] passed 1 out of the required 1 times. Success!
test_accuracy_fast_recursive[3.10-heap1] passed 1 out of the required 1 times. Success!
test_accuracy_fast_recursive[3.10-heap2] passed 1 out of the required 1 times. Success!
test_fork_wall_time[austin-3.10-heap0] passed 1 out of the required 1 times. Success!
test_fork_wall_time[austin-3.10-heap1] passed 1 out of the required 1 times. Success!
test_fork_wall_time[austin-3.10-heap2] passed 1 out of the required 1 times. Success!
test_fork_cpu_time_cpu_bound[3.10-heap0] passed 1 out of the required 1 times. Success!
test_fork_cpu_time_cpu_bound[3.10-heap1] passed 1 out of the required 1 times. Success!
test_fork_cpu_time_cpu_bound[3.10-heap2] passed 1 out of the required 1 times. Success!
test_fork_cpu_time_idle[3.10] passed 1 out of the required 1 times. Success!
test_fork_memory[3.10] passed 1 out of the required 1 times. Success!
test_fork_multiprocess[3.10] passed 1 out of the required 1 times. Success!
test_fork_full_metrics[3.10] passed 1 out of the required 1 times. Success!
test_pipe_wall_time[3.10] passed 1 out of the required 1 times. Success!
test_pipe_wall_time_multiprocess[3.10] passed 1 out of the required 1 times. Success!
test_pipe_wall_time_multiprocess_output[3.10] passed 1 out of the required 1 times. Success!

===End Flaky Test Report===
=========================== short test summary info ============================
FAILED test/test_cli.py::test_cli_permissions - AssertionError:               _   _
================== 1 failed, 27 passed, 325 skipped in 43.32s ==================
```
It seems to break on my NixOS 21.11 system due to https://github.com/P403n1x87/austin/blob/v3.3.0/test/test_cli.py#L71. More interestingly, it does not seem to break on Ubuntu+Nix. I cannot figure out what causes this difference, could this test be kernel dependent?
