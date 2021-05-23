From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Sun, 23 May 2021 20:18:16 +0000
Message-ID: <123401.rc637596277@nixpkgs.nixlore.dev>
In-Reply-To: <123401.rc637559400@nixpkgs.nixlore.dev>
References: <123401@nixpkgs.nixlore.dev> <123401.rc637559400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123401#discussion_r637596277
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20154,490 +20154,107 @@ in
> [...]
> +  linux_5_4 = linuxKernel.kernels.linux_5_4;
> +  linux-rt_5_4 = linuxKernel.kernels.linux_rt_5_4;
> +  linux_5_10 = linuxKernel.kernels.linux_5_10;
> +  linux-rt_5_10 = linuxKernel.kernels.linux_rt_5_10;
> +  linux_5_11 = linuxKernel.kernels.linux_5_11;
> +  linux_5_12 = linuxKernel.kernels.linux_5_12;
> +  linux-rt_5_11 = linuxKernel.kernels.linux_rt_5_11;
> +  # ------

Yes I was hoping that most people use the unversioned packages anyway, and those that do pin versions usually keep an eye on what happens in nixpkgs.
This is a problem in general I think: we lack a reliable channel to communicate changes. Although the release notes are still the closest thing to that we have, I guess.
Maybe we can add traces to these at some point (saying that they are deprecated) while still not breaking old configs.
