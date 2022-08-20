From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manim: fix build failure due to failing tests
Date: Sat, 20 Aug 2022 07:46:22 +0000
Message-ID: <187315.c1221252369@nixpkgs.nixlore.dev>
In-Reply-To: <187315@nixpkgs.nixlore.dev>
References: <187315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187315#issuecomment-1221252369
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have a Linux box, and the package is marked as broken on Darwin, so I cannot try.
> 
> But I am confused, it is green on Hydra:
> 
> https://hydra.nixos.org/job/nixpkgs/trunk/manim.x86_64-linux

This is indeed kind of puzzling... I just tried to build v0.16.0 and v.16.0.post0 on my system from up-todate nixpkgs-master with the same result:

```
=========================== short test summary info ============================
FAILED tests/test_graphical_units/test_mobjects.py::test_PointCloudDot
FAILED tests/test_graphical_units/test_threed.py::test_Torus
== 2 failed, 541 passed, 1 skipped, 5 xfailed, 1 xpassed in 289.21s (0:04:49) ==
Manim Community v0.16.0

error: builder for '/nix/store/lyy58z5knih7b5rkcn2j28pbl66s8h3v-manim-0.16.0test.drv' failed with exit code 1;
       last 10 log lines:
       > E           Max absolute difference: 255
       > E           Max relative difference: 2.42857143
       >
       > manim/utils/testing/_frames_testers.py:42: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/test_graphical_units/test_mobjects.py::test_PointCloudDot
       > FAILED tests/test_graphical_units/test_threed.py::test_Torus
       > == 2 failed, 541 passed, 1 skipped, 5 xfailed, 1 xpassed in 289.21s (0:04:49) ==
       > Manim Community v0.16.0
       >
       For full logs, run 'nix log /nix/store/lyy58z5knih7b5rkcn2j28pbl66s8h3v-manim-0.16.0test.drv'.
```

Seems to me that these tests touch some very edge-casey stuff...
