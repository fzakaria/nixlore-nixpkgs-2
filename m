From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Fri, 17 Sep 2021 14:57:26 +0000
Message-ID: <94032.c921864708@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-921864708
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just gave this a try. Using @jue89's derivation without the auto-patchelf hook together with buildFHSUserenv (and a wrapper to manually add davinci-resolve itself to `LD_LIBRARY_PATH` – not sure if there's a better way, I'm new to the whole wrapping applications thing) I am able to run `resolve` and it even creates a window, but then crashes immediately afterwards. Output:

```
ActCCMessage Already in Table: Code= c005, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c006, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c007, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= 2282, Mode=  0, Level=  0, CmdKey= 8, Option= 0
PnlMsgActionStringAdapter Already in Table: Code= 615e, Mode=  0, Level=  0, CmdKey= -1, Option= 0
log4cxx: No appender could be found for logger (BtCommon).
log4cxx: Please initialize the log4cxx system properly.
17.2.1.0012 Linux/Clang x86_64
Main thread starts: 80EEA680
log4cxx: setFile(./logs/rollinglog.txt,true) call failed.
log4cxx: IO Exception : status code = 2
0x7f6a80eea680 | Undefined            | INFO  | 2021-09-17 16:32:13,070 | --------------------------------------------------------------------------------
log4cxx: No output stream or file set for the appender named [RollLogAppender].
0x7f6a80eea680 | Undefined            | INFO  | 2021-09-17 16:32:13,070 | Loaded log config from /home/stuebinm/.local/share/DaVinciResolve/configs/log-conf.xml
0x7f6a80eea680 | Undefined            | INFO  | 2021-09-17 16:32:13,070 | --------------------------------------------------------------------------------
```

Looks as if it either can't open or create a file that it expects to be present, though I'm not sure why – it should have write permissions, but then I'm not very familiar with any of these c++ libs. Maybe it needs to be executed in some pre-defined directory?

As for patchelf: I wanted to try using it with the version from patchelf `master` (by just overriding the `src` on patchelf in nixpkgs `master`, since that appears to not yet be updated), but that just failed to build and I'm not really sure how to fix it.

My current state:

```nix
{ stdenv
, lib
, cacert
, curl
, runCommandLocal
, targetPlatform
, unzip
, appimage-run
, autoPatchelfHook
, addOpenGLRunpath
, libGLU
, alsaLib
, xlibs
, buildFHSUserEnv
, bash
, writeText
}:
let davinci = ();# jue89's derivation goes here; I cut it to keep things short(ish)
in
buildFHSUserEnv {
  name = "davinci-resolve";
  targetPkgs = pkgs: with pkgs; [
    librsvg libGLU libGL xlibs.libICE xlibs.libSM xlibs.libXxf86vm
    udev opencl-headers alsa-lib
    xlibs.libX11 xlibs.libXext expat
    zlib libuuid bzip2 libtool ocl-icd 
  ];

  runScript = "${bash}/bin/bash ${
    writeText "davinci-wrapper" 
    ''cd /tmp; echo $PWD; LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${davinci}/libs ${davinci}/bin/resolve''
  }";
}
```
