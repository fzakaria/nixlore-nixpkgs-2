From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-09-15
Date: Sun, 25 Sep 2022 21:40:34 +0000
Message-ID: <191339.c1257285222@nixpkgs.nixlore.dev>
In-Reply-To: <191339@nixpkgs.nixlore.dev>
References: <191339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191339#issuecomment-1257285222
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

onnxruntime has broken pkgconfig paths, which break the package. @jonringer @puffnfresh @ck3d 

```
prefix=/nix/store/jn1pym0anzhqnp1mw6m61aqfavjm90k4-onnxruntime-1.12.1
bindir=${prefix}//nix/store/jn1pym0anzhqnp1mw6m61aqfavjm90k4-onnxruntime-1.12.1/bin
mandir=${prefix}//nix/store/jn1pym0anzhqnp1mw6m61aqfavjm90k4-onnxruntime-1.12.1/share/man
docdir=${prefix}//nix/store/jn1pym0anzhqnp1mw6m61aqfavjm90k4-onnxruntime-1.12.1/share/doc/onnxruntime
libdir=${prefix}//nix/store/jn1pym0anzhqnp1mw6m61aqfavjm90k4-onnxruntime-1.12.1/lib
includedir=/nix/store/058z691fx95lr102l7bxrk4mzqjs5chm-onnxruntime-1.12.1-dev//nix/store/058z691fx95lr102l7bxrk4mzqjs5chm-onnxruntime-1.12.1-dev/include/onnxruntime

Name: onnxruntime
Description: ONNX runtime
URL: https://github.com/microsoft/onnxruntime
Version: 1.12.1
Libs: -L${libdir} -lonnxruntime
Cflags: -I${includedir}
