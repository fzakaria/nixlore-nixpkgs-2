From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Thu, 04 May 2023 16:30:11 +0000
Message-ID: <226734.c1535047340@nixpkgs.nixlore.dev>
In-Reply-To: <226734@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#issuecomment-1535047340
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm adding ROCm support to this derivation, and finally got the thing to build fully (pretty hacky solution for some problems, the ROCm backend has all kinds of hardcoded things that rely on monolithic ROCm installs, but that's another story). Ended up getting runtime error during some tests (permissions issue probably for nixbld user?), so I changed doCheck from true to !useROCm. This exposes a problem with the build (which is apparently being hidden by doCheck being enabled somehow?):

```
onnxruntime> CMake Error at /nix/store/12qkbaf261hgmjxybsggw1py4k6kc1hm-source/CMakeLists.txt:303 (message):
onnxruntime>   Protobuf compiler not found
onnxruntime> Call Stack (most recent call first):
onnxruntime>   /nix/store/12qkbaf261hgmjxybsggw1py4k6kc1hm-source/CMakeLists.txt:334 (relative_protobuf_generate_cpp)
```

you shouldn't have removed protobuf from buildInputs, I believe. Restoring that makes it work again with doCheck false
