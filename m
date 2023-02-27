From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: Questions about maintaining CUDA-related packaging
Date: Mon, 27 Feb 2023 12:17:53 +0000
Message-ID: <217780.c1446229402@nixpkgs.nixlore.dev>
In-Reply-To: <217780@nixpkgs.nixlore.dev>
References: <217780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217780#issuecomment-1446229402
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On multi-output derivations
>
>    Where do static libraries go? 

Ideally, we would like static libraries to go into separate outputs.
Use-case: a downstream package links against a shared library, its output is part of the runtime closure, but we don't need any static `.a` libraries at runtime. In case of `cudaPackages` this means gigabytes of useless extra weight, particularly bad for docker and singularity images built with Nix.

An annoying detail: when we splitting static libraries out in `cudaPackages`, we might find we need `symlinkJoin` more often because of build-scripts that expect "everything to be in one directory"

EDIT: Tracking in https://github.com/NixOS/nixpkgs/issues/224533
