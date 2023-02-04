From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: 2021.2 -> 2022.3.0
Date: Sat, 04 Feb 2023 17:51:55 +0000
Message-ID: <214574.c1416811602@nixpkgs.nixlore.dev>
In-Reply-To: <214574@nixpkgs.nixlore.dev>
References: <214574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214574#issuecomment-1416811602
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build openvino with `-DWITH_SYSTEMPROTOBUF:BOOL=ON` I'm getting

```
openvino> -- Found Protobuf: /nix/store/qnnpqln7cx726mfnx8348yil8jbk4l2k-protobuf-3.21.12/lib/libprotobuf.so (found suitable version "3.21.12", minimum required is "3.18.2") 
openvino> CMake Error at thirdparty/CMakeLists.txt:261 (set_property):
openvino>   set_property could not find TARGET protobuf::libprotobuf.  Perhaps it has
openvino>   not yet been created.
openvino> 
openvino> 
openvino> CMake Error at thirdparty/CMakeLists.txt:261 (set_property):
openvino>   set_property could not find TARGET protobuf::libprotobuf-lite.  Perhaps it
openvino>   has not yet been created.
openvino> 
openvino> 
openvino> CMake Error at thirdparty/CMakeLists.txt:282 (target_compile_options):
openvino>   Cannot specify compile options for target "protobuf::libprotobuf-lite"
openvino>   which is not built by this project.
openvino> 
openvino> 
openvino> CMake Error at thirdparty/CMakeLists.txt:282 (target_compile_options):
openvino>   Cannot specify compile options for target "protobuf::libprotobuf" which is
openvino>   not built by this project.
```

But even then it is an improvement over a broken package. :shrug:
