From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: 0.18 -> 0.19
Date: Tue, 05 Jul 2022 22:48:05 +0000
Message-ID: <180202.c1175576902@nixpkgs.nixlore.dev>
In-Reply-To: <180202@nixpkgs.nixlore.dev>
References: <180202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180202#issuecomment-1175576902
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having getting glasgow's tests to pass on macos 10.15 where they did before:

```
======================================================================
ERROR: test_build (glasgow.applet.interface.analyzer.AnalyzerAppletTestCase)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.10-glasgow-unstable-2021-12-12.drv-0/source/software/glasgow/applet/interface/analyzer/__init__.py", line 133, in test_build
    self.assertBuilds()
  File "/private/tmp/nix-build-python3.10-glasgow-unstable-2021-12-12.drv-0/source/software/glasgow/applet/__init__.py", line 232, in assertBuilds
    target.build_plan().execute()
  File "/private/tmp/nix-build-python3.10-glasgow-unstable-2021-12-12.drv-0/source/software/glasgow/target/hardware.py", line 118, in execute
    products  = self.lower.execute_local(build_dir)
  File "/nix/store/5yvg7j5yz0r6yap9p6jd6bv9lp5k3yh6-python3.10-amaranth-0.3/lib/python3.10/site-packages/amaranth/build/run.py", line 98, in execute_local
    subprocess.check_call(["sh", "{}.sh".format(self.script)])
  File "/nix/store/aqz4sk2zbi9gfcqgkmhyv5p258mkzvng-python3-3.10.5/lib/python3.10/subprocess.py", line 369, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['sh', 'build_top.sh']' returned non-zero exit status 1.

----------------------------------------------------------------------
Ran 244 tests in 273.111s

FAILED (errors=1, skipped=7)

```
