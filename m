From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 23:10:08 +0000
Message-ID: <240498.c1641102933@nixpkgs.nixlore.dev>
In-Reply-To: <240498@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#issuecomment-1641102933
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PR is marked as draft, but I was requested to review, so leaving a few comments here.

Thank you for taking a look! You were incredibly thorough and I really appreciate that :)

> Overall, I like the idea of reducing closure sizes but these changes do introduce a substantial amount of new code and additional complexity. I feel obligated to raise the question of whether this additional complexity is worth it. Reducing the pytorch closure size from 9.7G -> 8.4G is nice, but there's a lot of new code to maintain here.

The PyTorch closure size reduction is due solely to splitting cuDNN's static libraries out. Because it still relies on the CUDA Toolkit, we haven't seen any big reductions in closure size, but we will when we switch to the redistributables.

> A few general thoughts, poorly organized:
> 
> * `find_outputs` has far more code than I initially expected based on the functionality described in the README (Huge thanks for including a README btw!!). Could `find_outputs` be simplified -- possibly into a single script?
> * Is `find_outputs` necessary? Why not have each redist package offer all outputs, with logic to copy things into place. Some of these output directories would end up empty, but that doesn't seem problematic.
> 
> Perhaps I'm missing something?

You're right, `find_outputs` (now [`cuda-redist-find-features`](https://github.com/ConnorBaker/cuda-redist-find-features)) is fairly large for what it does. Part of that is because I tend to split out Python projects into many smaller modules, and part of that is because of the organic growth of the script over time.

Although, going forward, more functionality will likely be added to it. @SomeoneSerge and I had discussed including information about the architectures each package supports (or if they support any at all; some have no device code!). The motivation for this particular addition is the ability to substitute `linux-sbsa` (ARM Linux server) packages for `linux-aarch64` (NVIDIA Jetson devices) when it does not have its own package.

Personally, I'm strongly opposed to empty outputs. I feel that outputs signal the components a package provides, and that having an empty output is misleading. Aside from that, the multiple-outputs setup hook automatically deletes empty directories (including outputs): https://github.com/NixOS/nixpkgs/blob/7e67ece86476a82ea0e663c20c8190754c02d447/pkgs/build-support/setup-hooks/multiple-outputs.sh#L140 so I would need to patch that, or re-create the empty outputs in a very late stage.
