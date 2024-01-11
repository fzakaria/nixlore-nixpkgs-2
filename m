From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Thu, 11 Jan 2024 10:01:52 +0000
Message-ID: <260745.rc1448596594@nixpkgs.nixlore.dev>
In-Reply-To: <260745.rc1448575764@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev> <260745.rc1448575764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#discussion_r1448596594
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

If GPU support is provided via a package input argument, should it be enabled by default? I think that having a separate package for GPU support would make taking either as an input more complicated, we would need to take both, or propagate the `withCudaSupport` to all packages which use onnxruntime.

If GPU support is enabled by default, yes, it will be cached with Hydra. Therefore, it is probably best to let the user opt-out, and not have multiple variants of the same derivation. What do you think?
