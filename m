From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Gerbil Update
Date: Thu, 05 Nov 2020 19:00:33 +0000
Message-ID: <102936.rc518290192@nixpkgs.nixlore.dev>
In-Reply-To: <102936.patch.0febc5788322@nixpkgs.nixlore.dev>
References: <102936@nixpkgs.nixlore.dev> <102936.patch.0febc5788322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102936#discussion_r518290192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -94,6 +95,7 @@ gccStdenv.mkDerivation rec {
>  
>      # Now use the bootstrap compiler to build the real thing!
>      make -j$NIX_BUILD_CORES from-scratch
> +    ${if gambit-params.modules then "make -j$NIX_BUILD_CORES modules" else ""}

Can you use optionalString?
