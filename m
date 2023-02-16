From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mir: Fix parallelism in checkPhase
Date: Thu, 16 Feb 2023 13:15:43 +0000
Message-ID: <216560.c1433073422@nixpkgs.nixlore.dev>
In-Reply-To: <216560@nixpkgs.nixlore.dev>
References: <216560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216560#issuecomment-1433073422
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check results:

`ptest` is much more granular in its test listing/running.
```
        Start 119: mir_acceptance_tests.ServerConfigurationWrapping.*
        Start 120: mir_acceptance_tests.ServerConfigurationOptions.*
        Start 121: mir_acceptance_tests.ServerStopCallback.*
        Start 122: mir_acceptance_tests.CommandLineHandling.*
        Start 123: mir_acceptance_tests.TestInputDeviceHub.*
        Start 124: mir_acceptance_tests.TestSeatReport.*
        Start 125: mir_acceptance_tests.GbmKms/RenderingPlatformTest.*
        Start 126: mir_acceptance_tests.X11/RenderingPlatformTest.*
        Start 127: mir_acceptance_tests.EGLStreamKMS/RenderingPlatformTest.*
        Start 128: mir_acceptance_tests.Wayland/RenderingPlatformTest.*
        Start 129: mir_acceptance_tests.GbmKms/DisplayPlatformTest.*
        Start 130: mir_acceptance_tests.X11/DisplayPlatformTest.*
        Start 131: mir_acceptance_tests.EGLStreamKMS/DisplayPlatformTest.*
        Start 132: mir_acceptance_tests.Wayland/DisplayPlatformTest.*
```
vs
```
      Start  3: mir_acceptance_tests
```

As a result it can parallelises inside of those larger groups of tests.
(After patching out `nproc`)
```
checkPhase completed in 39 seconds
```
vs
```
checkPhase completed in 1 minutes 16 seconds
```

OTOH `ptest` causes the test output to differ on each run even more than it normally would, which rubs me the wrong way.
```
Run dashboard with model ptest
   Source directory: /build/mir-ctests-jUbZo
   Build directory: /build/mir-ctests-jUbZo
   Reading ctest configuration file: /build/mir-ctests-jUbZo/CTestConfig.cmake
   Site: 
   Build name: (empty)
   Use Experimental tag: 20230216-1159
```
Making this more reproducible requires creating specific files with specific contents, in order to make CTest reuse a fixed tag, and more messing with the ptest target's script to use a fixed test location. I think dealing with that isn't worth the payoff, the test suite already runs much faster than the main building anyway.

Regular test target it is.
