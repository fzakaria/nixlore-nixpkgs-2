From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 28 Mar 2023 23:59:13 +0000
Message-ID: <223664.rc1151266294@nixpkgs.nixlore.dev>
In-Reply-To: <223664.patch.bd62420fd387@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.patch.bd62420fd387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1151266294
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/stdenv.nix b/pkgs/development/compilers/cudatoolkit/stdenv.nix
> @@ -0,0 +1,10 @@
> [...]
> +, stdenv
> +, compatibleStdenv
> +}:
> +
> +overrideCC stdenv (wrapCCWith rec {
> +  cc = compatibleStdenv.cc.cc;
> +  libcxx = stdenv.cc.cc.lib;
> +})

I've never used `wrapCCWith` and `overrideCC` before, so I've no idea if I'm doing this correctly. I'm also probably abusing the `libcxx` argument, I guess it's a hatch for clang, but it did the job for me somehow

I'd really appreciate a comment from @FRidh who had suggested `overrideCC` at some point
