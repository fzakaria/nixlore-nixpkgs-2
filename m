From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 31 Oct 2023 13:03:18 +0000
Message-ID: <256230.rc1377553987@nixpkgs.nixlore.dev>
In-Reply-To: <256230.patch.79a7186f1ce8@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.patch.79a7186f1ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1377553987
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -4,6 +4,10 @@
>    MPISupport ? false, mpi,
>    buildDocs ? false,
>  
> +  # tests.cudaAvailable:
> +  callPackage,
> +  torch,

@SomeoneSerge wouldn't this pull in the default version of `torch` in `python3Packages` instead of whichever version we produce here? For example, if we're in the `torchWithCuda` or `torchWithRocm` derivation, we should make sure that we pass that along to `passthru.tests`.

I think we can do that with something like

```nix
let
  self = buildPythonPackage {
    ...
    passthru.tests.cudaAvailable = callPackage ./test-cuda.nix { torch = self; };
  }
in
self
```
