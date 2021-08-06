From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to avoid python packages conflicts when changing stdenv?
Date: Fri, 06 Aug 2021 19:54:38 +0000
Message-ID: <117065.c894485971@nixpkgs.nixlore.dev>
In-Reply-To: <117065@nixpkgs.nixlore.dev>
References: <117065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117065#issuecomment-894485971
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

let me refresh the issue.

I also struggle with interpreter replacement and face duplicated toml package.
The bug is reproduced with following schema:
```
{ pkgs ? import <nixpkgs> {} }:

let
  myPatchedPython = (pkgs.python39.overrideAttrs (old:  {
    src = pkgs.fetchFromGitHub {
      owner = "python";
      repo = "cpython";
      rev = "0a7dcbdb13f1f2ab6e76e1cff47e80fb263f5da0"; # 3.9.5                                                               
      sha256 = "0fw1bdphhahr4syahd6ii732ryfpxzlbpxjc3r81bi05yvhybd3q";
    };

    preBuild=''                                                                                                               
      export LIBFFI_INCLUDEDIR=${pkgs.libffi.dev}/include                                                                     
      export SDKROOT="/Library/Developer/CommandLineTools/SDKs/MacOSX10.12.sdk"                                               
    '';

    commonPreHook = ''                                                                                                        
      export LIBFFI_INCLUDEDIR=${pkgs.libffi.dev}/include                                                                     
      export SDKROOT="/Library/Developer/CommandLineTools/SDKs/MacOSX10.12.sdk";                                              
    '';

    LIBFFI_INCLUDEDIR="${pkgs.libffi.dev}/include";
    CFLAGS="-iwithprefix ${pkgs.libffi.dev}/include";

    buildInputs = old.buildInputs ++ [
      pkgs.libffi
      pkgs.tcl-8_6
      pkgs.tk-8_6
      pkgs.darwin.apple_sdk.frameworks.Tcl
    ];
    doCheck = false;
    LDFLAGS = " -L${pkgs.tcl-8_6}/lib -L${pkgs.tk-8_6}/lib " + old.LDFLAGS;
  }));

  # replace python in packages                                                                                                
  pa-py-pkgs = myPatchedPython.override { self = myPatchedPython; };

in pa-py-pkgs.pkgs.pygogo
```
log ends with errors:
```
pythonCatchConflictsPhase
Found duplicated packages in closure for dependency ‘toml’:
toml 0.10.2 (/nix/store/rxkbpax8krb083hmpkl570qgk4m948hv-python3.9-toml-0.10.2/lib/python3.9/site-packages)
toml 0.10.2 (/nix/store/gmv2cfzs5i4ssnk016rhy44dn9j8mh2k-python3.9-toml-0.10.2/lib/python3.9/site-packages)
```
python version doesn't matter and other python package (e.g. pygit2) are affected but all.
