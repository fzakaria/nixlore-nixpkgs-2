From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.pytorch-pfn-extras
Date: Fri, 01 Sep 2023 19:22:08 +0000
Message-ID: <252741.c1703225008@nixpkgs.nixlore.dev>
In-Reply-To: <252741@nixpkgs.nixlore.dev>
References: <252741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252741#issuecomment-1703225008
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Narrowed this down a bit:
* python3Packages.torch (`propagatedBuildInputs` of pytorch-pfn-extras) depends on python3Packages.protobuf4
* python3Packages.onnx (`nativeCheckInputs` of pytorch-pfn-extras) depends on python3Packages.protobuf3

The "right" solution here is to update onnx to build against protobuf4. This is advertised as possible by upstream (https://github.com/onnx/onnx/issues/4239), but I was not immediately able to make it work (https://github.com/onnx/onnx/issues/5563).

Alternatively, we could just drop onnx from nativeCheckInputs and skip the relevant tests until https://github.com/onnx/onnx/issues/5563 is resolved.
