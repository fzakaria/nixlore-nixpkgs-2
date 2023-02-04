From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] frigate: init at 0.12.0
Date: Sat, 04 Feb 2023 15:21:02 +0000
Message-ID: <214428.c1416780264@nixpkgs.nixlore.dev>
In-Reply-To: <214428@nixpkgs.nixlore.dev>
References: <214428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214428#issuecomment-1416780264
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build with `-DWITH_SYSTEMPROTOBUF:BOOL=ON` I'm getting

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
