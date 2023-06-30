From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvino: 2022.3.0 -> 2023.0.0; frigate: 0.12.0 -> 0.12.1
Date: Fri, 30 Jun 2023 18:43:49 +0000
Message-ID: <240763.c1615061153@nixpkgs.nixlore.dev>
In-Reply-To: <240763@nixpkgs.nixlore.dev>
References: <240763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240763#issuecomment-1615061153
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on aarch64-linux. Tried passing in scons, but it forcibly overrides phases and complains about a missing SConstruct file.

```
error: builder for '/nix/store/rizhy7knrij7vqyqwkmsbg0i1f0b51gd-openvino-2023.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > -- Found OpenMP: TRUE (found version "4.5")
       > -- Configure to build /build/source/src/plugins/intel_cpu/thirdparty/ComputeLibrary
       > CMake Error at src/plugins/intel_cpu/thirdparty/FindACL.cmake:80 (message):
       >   Scons tool is not found!
       > Call Stack (most recent call first):
       >   src/plugins/intel_cpu/thirdparty/onednn/cmake/ACL.cmake:32 (find_package)
       >   src/plugins/intel_cpu/thirdparty/onednn/CMakeLists.txt:127 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/rizhy7knrij7vqyqwkmsbg0i1f0b51gd-openvino-2023.0.0.drv'.
