From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Wed, 04 Oct 2023 07:22:01 +0000
Message-ID: <212119.rc1345315244@nixpkgs.nixlore.dev>
In-Reply-To: <212119.rc1343790214@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.rc1343790214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1345315244
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +, ...
> +}:
> +let
> +  bpftool =
> +    stdenv.mkDerivation {
> +      pname = "bpftool";
> +      version = "eunomia-edition-20230311";
> +      src = fetchFromGitHub {

> This is specialized for some functions and has finally been embedded into the ecc binary, is it really necessary to create a new package?
> 
> And as I know it may soon be rewritten and this fork may not maintained after that. [eunomia-bpf/eunomia-bpf#183](https://github.com/eunomia-bpf/eunomia-bpf/issues/183)

Thanks for the link. Considering it, it may indeed be the right thing to not add a global package in `all-packages.nix`. However, it'd be nice to put that link in a comment near where the package is defined, so other users of this package could track that issue.
