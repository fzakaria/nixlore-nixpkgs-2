From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchvision: added cudaSupport option
Date: Sun, 08 Aug 2021 10:58:50 +0000
Message-ID: <132917.rc684755803@nixpkgs.nixlore.dev>
In-Reply-To: <132917.patch.46676063acf3@nixpkgs.nixlore.dev>
References: <132917@nixpkgs.nixlore.dev> <132917.patch.46676063acf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132917#discussion_r684755803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -10,9 +11,19 @@
> [...]
> -buildPythonPackage rec {
> +let
> +  cudatoolkit_joined = symlinkJoin {
> +    name = "${cudatoolkit.name}-unsplit";
> +    paths = [ cudatoolkit.out cudatoolkit.lib ];
> +  };
> +  final_cudaSupport = if cudaSupport == null then pytorch.cudaSupport else cudaSupport;
> +  cudaArchStr = if final_cudaSupport then lib.strings.concatStringsSep ";" pytorch.cudaArchList else "";

```suggestion
  cudaArchStr = lib.optionalString cudaSupport then lib.strings.concatStringsSep ";" pytorch.cudaArchList;
```
