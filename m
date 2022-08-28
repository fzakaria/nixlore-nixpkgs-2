From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tiled: 1.8.4 -> 1.9.1
Date: Sun, 28 Aug 2022 22:15:21 +0000
Message-ID: <188687.c1229565141@nixpkgs.nixlore.dev>
In-Reply-To: <188687@nixpkgs.nixlore.dev>
References: <188687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188687#issuecomment-1229565141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the package another time will not change something about the following build error:
```
building '/nix/store/vr30rz30xvmrcm24jdkd798qwqdrkdyw-source.drv'...
trying https://github.com/bjorn/tiled/archive/v1.9.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 16.3M    0 16.3M    0     0  11.0M      0 --:--:--  0:00:01 --:--:-- 14.8M
unpacking source archive /build/v1.9.1.tar.gz
building '/nix/store/bkv5chxpmp8magybl120djx4lk9rl4wh-tiled-1.9.1.drv'...
qmakePrePhase
qtPreHook
unpacking sources
unpacking source archive /nix/store/ynhc9a4g9p15dlw1abhnwm6p5qccx86f-source
source root is source
patching sources
configuring
QMAKEPATH=/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev:/nix/store/mm8xz9fqjamba7pjvlk7z9rpib7v4x7a-qtwayland-5.15.5-dev:/nix/store/l2v8rq9282bhpfd8d272mvgs8gdzggj5-qtdeclarative-5.15.5-dev:/nix/store/07k3q3mb98h8ckwvrzf4si4qxzl1gw14-qtsvg-5.15.5-dev:/nix/store/885jxk7jglx7pnikyl239lbnlm3c1ps5-qttools-5.15.5-dev
qmake PREFIX=/nix/store/cbl86s3nxgmp63nj5zgmfw43if9caz60-tiled-1.9.1 NIX_OUTPUT_OUT=/nix/store/cbl86s3nxgmp63nj5zgmfw43if9caz60-tiled-1.9.1 NIX_OUTPUT_DEV=/nix/store/cbl86s3nxgmp63nj5zgmfw43if9caz60-tiled-1.9.1 NIX_OUTPUT_BIN=/nix/store/cbl86s3nxgmp63nj5zgmfw43if9caz60-tiled-1.9.1 NIX_OUTPUT_DOC=/nix/store/cbl86s3nxgmp63nj5zgmfw43if9caz60-tiled-1.9.1/share/doc/qt-5.15.5 NIX_OUTPUT_QML=/nix/store/cbl86s3nxgmp63nj5zgmfw43if9caz60-tiled-1.9.1/lib/qt-5.15.5/qml NIX_OUTPUT_PLUGIN=/nix/store/cbl86s3nxgmp63nj5zgmfw43if9caz60-tiled-1.9.1/lib/qt-5.15.5/plugins CONFIG+=release QMAKE_LRELEASE=/nix/store/885jxk7jglx7pnikyl239lbnlm3c1ps5-qttools-5.15.5-dev/bin/lrelease
Usage: qmake [mode] [options] [files]
QMake has two modes, one mode for generating project files based on
some heuristics, and the other for generating makefiles. Normally you
shouldn't need to specify a mode, as makefile generation is the default
mode for qmake, but you may use this to test qmake on an existing project
Mode:
  -project       Put qmake into project file generation mode
                 In this mode qmake interprets [files] as files to
                 be added to the .pro file. By default, all files with
                 known source extensions are added.
                 Note: The created .pro file probably will 
                 need to be edited. For example add the QT variable to 
                 specify what modules are required.
  -makefile      Put qmake into makefile generation mode (default)
                 In this mode qmake interprets files as project files to
                 be processed, if skipped qmake will try to find a project
                 file in your current working directory
Warnings Options:
  -Wnone         Turn off all warnings; specific ones may be re-enabled by
                 later -W options
  -Wall          Turn on all warnings
  -Wparser       Turn on parser warnings
  -Wlogic        Turn on logic warnings (on by default)
  -Wdeprecated   Turn on deprecation warnings (on by default)
Options:
   * You can place any variable assignment in options and it will be *
   * processed as if it was in [files]. These assignments will be    *
   * processed before [files] by default.                            *
  -o file        Write output to file
  -d             Increase debug level
  -t templ       Overrides TEMPLATE as templ
  -tp prefix     Overrides TEMPLATE so that prefix is prefixed into the value
  -help          This help
  -v             Version information
  -early         All subsequent variable assignments will be
                 parsed right before default_pre.prf
  -before        All subsequent variable assignments will be
                 parsed right before [files] (the default)
  -after         All subsequent variable assignments will be
                 parsed after [files]
  -late          All subsequent variable assignments will be
                 parsed right after default_post.prf
  -norecursive   Don't do a recursive search
  -recursive     Do a recursive search
  -set <prop> <value> Set persistent property
  -unset <prop>  Unset persistent property
  -query <prop>  Query persistent property. Show all if <prop> is empty.
  -qtconf file   Use file instead of looking for qt.conf
  -cache file    Use file as cache           [makefile mode only]
  -spec spec     Use spec as QMAKESPEC       [makefile mode only]
  -nocache       Don't use a cache file      [makefile mode only]
  -nodepend      Don't generate dependencies [makefile mode only]
  -nomoc         Don't generate moc targets  [makefile mode only]
  -nopwd         Don't look for files in pwd [project mode only]
error: builder for '/nix/store/bkv5chxpmp8magybl120djx4lk9rl4wh-tiled-1.9.1.drv' failed with exit code 1;
```
