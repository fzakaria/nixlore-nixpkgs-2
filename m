From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Tue, 31 Oct 2023 17:02:32 +0000
Message-ID: <256230.rc1377911039@nixpkgs.nixlore.dev>
In-Reply-To: <256230.rc1377553987@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev> <256230.rc1377553987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#discussion_r1377911039
X-GitHub-Login: SomeoneSerge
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

No, I'm not sure we want that. If anything, we may want to take specifically `torchWithCuda` from the package set instead of `torch`. It's the same for all other passthru tests that are based on overriding the parent derivation with `doCheck`: they really test the instance from the package set, even if you override it locally. If you want to test the overridden version, I think you have to overlay the package set.

Besides, I'm pretty sure `self = buildPythonpackage` will actually fail at `overridePythonAttrs`. Maybe `finalAttrs` could work, if we really wanted to make this happen. Then we should do the same thing to the rest of nixpkgs:)
