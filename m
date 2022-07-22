From: "rambip" <rambip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasienv and wasi-sdk to build webassembly packages (wasi)
Date: Fri, 22 Jul 2022 09:34:02 +0000
Message-ID: <182356.c1192378085@nixpkgs.nixlore.dev>
In-Reply-To: <182356@nixpkgs.nixlore.dev>
References: <182356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182356#issuecomment-1192378085
X-GitHub-Login: rambip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I didn't realize it was basically a wrapper around [wasi-sdk](https://github.com/WebAssembly/wasi-sdk)

This one is maintained, the last change was 2 months ago.

I have a nix-expression for it, but I don't have the computing ressources necessary to compile it from source:

```nix
wasi_sdk_src = pkgs.stdenv.mkDerivation {
    name = "wasi-sdk";
    version = "16.0";
    dontConfigure = true;
    buildInputs = [pkgs.clang pkgs.cmake pkgs.ninja pkgs.python3];
    src = pkgs.fetchFromGitHub {
        owner = "WebAssembly";
        repo = "wasi-sdk";
        rev = "wasi-sdk-16";
        hash = "sha256-inHa5pps15dHT2BPD/WEoXIJ7njDlGXObx7tfZOi1/I";
        fetchSubmodules = true;
    };
    buildPhase = ''
    NINJA_FLAGS=-v make package
    '';
    installPhase = ''
    mkdir -p $out
    cp -r dist $out/bin
    '';
};
```

Should I edit the issue's title ?
