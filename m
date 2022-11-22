From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: Packaging the Flutter engine
Date: Tue, 22 Nov 2022 20:19:50 +0000
Message-ID: <201574.c1324194841@nixpkgs.nixlore.dev>
In-Reply-To: <201574@nixpkgs.nixlore.dev>
References: <201574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201574#issuecomment-1324194841
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not ideal, as prebuilt engine artifacts require patching for Nix(OS) compatibility.

what exactly is the benefit of a source build?
flutter is a giant project and takes forever to build

> * https://github.com/flutter/flutter/wiki/Setting-up-the-Engine-development-environment

misleading, we dont need push access

we just need
https://github.com/flutter/flutter/wiki/Compiling-the-engine#compiling-for-macos-or-linux

a bit cleaned up
```nix
/*
https://github.com/NixOS/nixpkgs/issues/201574
*/

{ stdenv
, lib
, fetchgit
, fetchFromGitHub
, writeShellScriptBin
, python3
, git
, cacert
, ninja
}:

let
  depot_tools = fetchgit {
    url = "https://chromium.googlesource.com/chromium/tools/depot_tools";
    rev = "30e3ce8b1c670be00c4957fe773ffb8ff986ed8f";
    sha256 = "sha256-R9CX/xzvLiOVQmAsviTFUFv6DiStxa0b6O0zHNaH6SY=";
  };
  gclient = writeShellScriptBin "gclient" ''
    ${python3.withPackages (py: with py; [ google-auth-httplib2 ])}/bin/python ${depot_tools}/gclient.py "$@"
  '';
in

stdenv.mkDerivation rec {
  pname = "flutter-engine";
  version = "981fe92ab998d655abded58f1f0ef2a8daeadd02";

  # https://github.com/flutter/engine
  src = fetchFromGitHub {
    owner = "flutter";
    repo = "engine";
    rev = version;
    sha256 = "sha256-9uY7Q8ZR51vB7vsjEPGAWyvhOKRfdj5B8o0KwypwdTY=";
  };

  # only fetching the sources takes 1 hour ...
  deps = stdenv.mkDerivation {
    inherit src;
    name = "${pname}-${version}-deps";
    nativeBuildInputs = [
      gclient
      git
      cacert # fix: error:16000069:STORE routines::unregistered scheme
    ];
    outputHashAlgo = "sha256";
    outputHashMode = "recursive";
    outputHash = ""; # TODO
    # TODO copy less? copy only some folders, then merge with source
    buildPhase = ''
      (
        set -x
        gclient config https://github.com/flutter/engine
        gclient sync --revision engine@${version} --shallow --verbose
        cp -r . $out
      )
    '';
  };

  postUnpack = ''
    (
      cd $sourceRoot
      echo TODO merge with source. copy or symlink ${deps}
      exit 1
    )
  '';

  nativeBuildInputs = [
    ninja
  ];

  /*
    TODO
    https://github.com/flutter/flutter/wiki/Compiling-the-engine#compiling-for-macos-or-linux
    this will take forever ...
  */
  buildPhase = ''
    ./flutter/tools/gn --unoptimized # to prepare your build files.
    ninja -C out/host_debug_unopt # to build a desktop unoptimized binary.
  '';
}
```
this currently throws
```
FileNotFoundError: [Errno 2] No such file or directory: 'cipd'
```
```
...
[0:50:21] Finished running: git checkout --quiet bea8d2471bd912220ba59032e0738f3364632657
[0:50:21] Finished running: git rev-parse --abbrev-ref=strict HEAD
[0:50:21] Checked out bea8d2471bd912220ba59032e0738f3364632657 to a detached HEAD. Before making any commits
in this repo, you should use 'git checkout <branch>' to switch 
to an existing branch or use 'git checkout origin -b <branch>' to
create a new branch for your work.
[0:50:21] Finished running: git -c core.quotePath=false ls-files
[0:50:21] Finished running: git rev-parse --verify HEAD
[0:50:21] Finished running: git rev-parse HEAD
[0:50:21] Finished.
----------------------------------------
Traceback (most recent call last):
  File "/nix/store/hz51dw0z29igm0ic3ka67ya5izjkyp4r-depot_tools-30e3ce8/subprocess2.py", line 158, in __init__
    super(Popen, self).__init__(args, **kwargs)
  File "/nix/store/xcaaly5shfy227ffs8nipxrd49b56iqq-python3-3.10.8/lib/python3.10/subprocess.py", line 971, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/xcaaly5shfy227ffs8nipxrd49b56iqq-python3-3.10.8/lib/python3.10/subprocess.py", line 1847, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'cipd'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/hz51dw0z29igm0ic3ka67ya5izjkyp4r-depot_tools-30e3ce8/metrics.py", line 291, in print_notice_and_exit
    yield
  File "/nix/store/hz51dw0z29igm0ic3ka67ya5izjkyp4r-depot_tools-30e3ce8/gclient.py", line 3489, in <module>
    sys.exit(main(sys.argv[1:]))
  File "/nix/store/hz51dw0z29igm0ic3ka67ya5izjkyp4r-depot_tools-30e3ce8/gclient.py", line 3475, in main
    return dispatcher.execute(OptionParser(), argv)
  File "/nix/store/hz51dw0z29igm0ic3ka67ya5izjkyp4r-depot_tools-30e3ce8/subcommand.py", line 252, in execute
    return command(parser, args[1:])
  File "/nix/store/hz51dw0z29igm0ic3ka67ya5izjkyp4r-depot_tools-30e3ce8/gclient.py", line 3026, in CMDsync
    ret = client.RunOnDeps('update', args)
  File "/nix/store/hz51dw0z29igm0ic3ka67ya5izjkyp4r-depot_tools-30e3ce8/gclient.py", line 2057, in RunOnDeps
    self._cipd_root.run(command)
  File "/nix/store/hz51dw0z29igm0ic3ka67ya5izjkyp4r-depot_tools-30e3ce8/gclient_scm.py", line 1638, in run
    self.ensure()
  File "/nix/store/hz51dw0z29igm0ic3ka67ya5izjkyp4r-depot_tools-30e3ce8/gclient_scm.py", line 1633, in ensure
    gclient_utils.CheckCallAndFilter(
  File "/nix/store/hz51dw0z29igm0ic3ka67ya5izjkyp4r-depot_tools-30e3ce8/gclient_utils.py", line 643, in CheckCallAndFilter
    kid = subprocess2.Popen(
  File "/nix/store/hz51dw0z29igm0ic3ka67ya5izjkyp4r-depot_tools-30e3ce8/subprocess2.py", line 172, in __init__
    raise OSError('Execution failed with error: %s.\n'
OSError: Execution failed with error: [Errno 2] No such file or directory: 'cipd'.
Check that None or cipd exist and have execution permission.
```
`cipd` is part of https://chromium.googlesource.com/chromium/tools/depot_tools
