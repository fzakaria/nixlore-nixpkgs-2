From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 02:54:44 +0000
Message-ID: <218265.rc1123978108@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.5f4bdbe6c387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123978108
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/overrides.nix b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix
> @@ -20,6 +20,27 @@ in (lib.filterAttrs (attr: _: (prev ? "${attr}")) {
> [...]
> +  cuda_nvcc = prev.cuda_nvcc.overrideAttrs (oldAttrs:
> +    let
> +      inherit (prev.cudatoolkit) cc;
> +    in
> +    {
> +      postInstall = (oldAttrs.postInstall or "") + ''
> +        # Point NVCC at a compatible compiler
> +        # FIXME: non-redist cudatoolkit copy-pastes this code

let's try to keep comments out of shell strings and in nix as much as possible. otherwise drv hashes change every time we change comments
