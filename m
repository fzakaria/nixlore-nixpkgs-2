From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 06 Apr 2023 21:10:50 +0000
Message-ID: <223664.rc1160261901@nixpkgs.nixlore.dev>
In-Reply-To: <223664.rc1160253845@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.rc1160253845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1160261901
X-GitHub-Login: samuela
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

oh I didn't realize that libcxx was a clang-specific library. I assumed that gcc also called it libcxx. Perhaps "for clang's libcxx" would be clearest?
