From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 06 Apr 2023 21:05:57 +0000
Message-ID: <223664.rc1160258676@nixpkgs.nixlore.dev>
In-Reply-To: <223664.rc1160253845@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.rc1160253845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1160258676
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/stdenv.nix b/pkgs/development/compilers/cudatoolkit/stdenv.nix
> @@ -1,10 +1,17 @@
> [...]
>  
> -overrideCC stdenv (wrapCCWith rec {
> -  cc = compatibleStdenv.cc.cc;
> -  libcxx = stdenv.cc.cc.lib;
> +overrideCC nixpkgsStdenv (wrapCCWith {
> +  cc = nvccCompatibleStdenv.cc.cc;
> +
> +  # This option is for libcxx, but we (ab)use it for gcc's libstdc++. Note that

No, I meant it this way, but maybe "for clang" is clearer?
