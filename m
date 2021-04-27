From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ethminer: provide a CUDA-free version
Date: Tue, 27 Apr 2021 19:24:16 +0000
Message-ID: <120588.rc621527501@nixpkgs.nixlore.dev>
In-Reply-To: <120588.rc621209368@nixpkgs.nixlore.dev>
References: <120588@nixpkgs.nixlore.dev> <120588.rc621209368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120588#discussion_r621527501
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -8,29 +9,30 @@
>    boost,
>    makeWrapper,
>    cudatoolkit,
> +  withCuda ? cudatoolkit != null,

This is really badly documented, but the default name for this flag now seems to be `cudaSupport, with its value set to `config.cudaSupport`:

https://github.com/NixOS/nixpkgs/blob/350f9bd822e1c5017482e6364dbafda36ff4157a/pkgs/top-level/all-packages.nix#L1723

This has the benefit that if someone already has `cudaSupport = true; allowUnfree = true` in their nixpkgs `config`, CUDA support would also be enabled automatically for ethminer.
