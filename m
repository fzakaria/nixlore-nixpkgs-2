From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Wed, 05 Oct 2022 10:23:13 +0000
Message-ID: <188719.c1268242620@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1268242620
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a start:

default.nix:
```
{ stdenv, fetchFromGitHub, xxd, tensorflow-lite, libusb1, abseil-cpp, flatbuffers }:
stdenv.mkDerivation rec {
  name = "${pname}-${version}";
  pname = "libedgetpu";
  version = "grouper";
  src = fetchFromGitHub {
    owner = "google-coral";
    repo = pname;
    rev = "release-${version}";
    sha256 = "sha256-73hwItimf88Iqnb40lk4ul/PzmCNIfdt6Afi+xjNiBE=";
  };
  patches = [ ./libedgetpu-stddef.diff ];
  makeFlags = ["-f" "makefile_build/Makefile" "libedgetpu" ];
  buildInputs = [ libusb1 abseil-cpp flatbuffers ];
  nativeBuildInputs = [ xxd ];
  TFROOT = "${tensorflow-lite.src}";
  # todo: missing dependency
  #    driver/beagle/beagle_kernel_top_level_handler.cc
  # -> driver/beagle/beagle_kernel_top_level_handler.h
  # -> fatal error: api/driver_options_generated.h: No such file or directory
  enableParallelBuilding = false;
  installPhase = ''
    mkdir -p $out/lib
    cp out/direct/k8/libedgetpu.so.1.0 $out/lib
    ln -s $out/lib/libedgetpu.so.1.0 $out/lib/libedgetpu.so.1
  '';
}
```
libedgetpu-stddef.diff:
```
diff --git a/api/allocated_buffer.h b/api/allocated_buffer.h
index 97740f0..7bc0547 100644
--- a/api/allocated_buffer.h
+++ b/api/allocated_buffer.h
@@ -16,6 +16,7 @@
 #define DARWINN_API_ALLOCATED_BUFFER_H_
 
 #include <functional>
+#include <cstddef>
 
 namespace platforms {
 namespace darwinn {
```
