From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: update 0.38.1
Date: Sun, 27 Sep 2020 23:32:22 +0000
Message-ID: <98598.rc495631875@nixpkgs.nixlore.dev>
In-Reply-To: <98598.rc495623406@nixpkgs.nixlore.dev>
References: <98598@nixpkgs.nixlore.dev> <98598.rc495623406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598#discussion_r495631875
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -1,85 +1,115 @@
> [...]
> +# https://reviews.llvm.org/rG9f4f237e29e7150dfcf04ae78fa287d2dc8d48e2
> +
> +    fetchSubmodules = true;
>    };
>  
> -  buildInputs = [ llvm makeWrapper which libxml2 ];
> +# build time dependencies for the patched LLVM also need patches
> +#  googletest = fetchurl {

I'm confused.  If I remove buildInputs then I don't have access to cmake which means it won't build at all.
