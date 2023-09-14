From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.onnx: switch to protobuf 4.x
Date: Thu, 14 Sep 2023 22:50:04 +0000
Message-ID: <255077.c1720255218@nixpkgs.nixlore.dev>
In-Reply-To: <255077@nixpkgs.nixlore.dev>
References: <255077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255077#issuecomment-1720255218
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that although Onnx's `main` branch does both use C++ 14 by default and makes the C++ version configurable via command line arguments to cmake, on the `v1.14.1` tag it uses C++ 11 and isn't configurable: https://github.com/onnx/onnx/blob/v1.14.1/CMakeLists.txt#L61

We could try to use `fetchpatch` with the upstream patches that bump/make the C++ version configurable ([1](https://github.com/onnx/onnx/commit/a979e756133167e0bdf5af23441cca4d189e805c), [2](https://github.com/onnx/onnx/commit/8a980683df9acbcb82dc3385fc7eb8cce4ed840f)) but they don't seem to apply cleanly, so I'd suggest just the hackier solution of adding a `substituteInPlace`:

```
substituteInPlace CMakeLists.txt \
  --replace 'CMAKE_CXX_STANDARD 11' 'CMAKE_CXX_STANDARD 17'
```

(I think C++ 14 isn't sufficient for our version of abseil btw, so using C++ 17 here)
