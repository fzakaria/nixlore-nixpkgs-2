From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.{torch,triton}: two copies of llvm in the closure
Date: Sun, 12 Nov 2023 16:09:26 +0000
Message-ID: <256571.c1807170527@nixpkgs.nixlore.dev>
In-Reply-To: <256571@nixpkgs.nixlore.dev>
References: <256571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256571#issuecomment-1807170527
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid we may still be suffering from this issue: there's only `rocm-llvm-llvm` in the closure of `python3Packages.torchWithRocm`, but there's both a `rocm-llvm-llvm` and an `openai-triton-llvm` in the closure of `python3.withPackages (ps: [ ps.torchWithRocm ])` which includes the `propagatedBuildInputs`:

- https://gist.github.com/SomeoneSerge/e1688241ea9985a109bba24899834124#file-tree-txt-L550
- https://gist.github.com/SomeoneSerge/e1688241ea9985a109bba24899834124#file-tree-txt-L444

Each is about 1.5GiB of added size judging by `nix-tree` (these are negligible though, compared to the total 17GiB of `rocm-merged`)

@Madouura could you please confirm my interpretation and reopen the issue?


EDIT: the `cudaSupport = true` variant seems fine at this point, it only contains the `openai-triton-llvm`
