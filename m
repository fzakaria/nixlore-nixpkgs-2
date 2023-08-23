From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Wed, 23 Aug 2023 23:47:49 +0000
Message-ID: <240498.rc1303646020@nixpkgs.nixlore.dev>
In-Reply-To: <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1303646020
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -54,3 +54,65 @@ for your specific card(s).
> [...]
> +
> +4. Include the path to the new manifest in `pkgs/development/compilers/cudatoolkit/redist/extension.nix`.
> +
> +### Updating the CUDA Toolkit {#updating-the-cuda-toolkit}
> +
> +> **WARNING**
> +>
> +> While the CUDA Toolkit is still available in Nixpkgs, it is not recommended for use and should be considered deprecated.

This portion e.g. _I thought I had commented on the PR earlier, but I now suspect must've left the comment at the commit or something (is github getting more confusing over time?)_

Back to the point, the phrase "CUDA Toolkit ... should be considered deprecated" probably conveys the wrong idea. The redist-n-splayed distribution of the cuda toolkit is still cuda toolkit. What's being deprecated is the `cudaPackages.cudatoolkit` attribute, associated with the runfile-based cuda distribution. I think it's easiest that we directly refer to the attributes when we talk about these things in the documentation
