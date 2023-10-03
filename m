From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Tue, 03 Oct 2023 15:51:01 +0000
Message-ID: <212119.rc1344336646@nixpkgs.nixlore.dev>
In-Reply-To: <212119.rc1343790214@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.rc1343790214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1344336646
X-GitHub-Login: oluceps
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

> > This fork made some changes to generate json format skeleton.
> 
> It'd have been nice if they had contributed those features upstream. Are you aware of such attempts? In case they are not interested in such contributions, I think the right thing to do would be to create an alternative `bpftools-enumia` attribute in `all-packages.nix`, with a `meta` attribute, mentioning this is a fork, and mention what features are not available upstream.

This is specialized for some functions and has finally been embedded into the ecc binary, is it really necessary to create a new package?

And as I know it may soon be rewritten and this fork may not maintained after that. https://github.com/eunomia-bpf/eunomia-bpf/issues/183
