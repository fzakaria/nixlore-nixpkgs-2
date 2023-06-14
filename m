From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jax/jaxlib upgrade
Date: Wed, 14 Jun 2023 12:33:28 +0000
Message-ID: <237648.rc1229539280@nixpkgs.nixlore.dev>
In-Reply-To: <237648.patch.fabbfd646e67@nixpkgs.nixlore.dev>
References: <237648@nixpkgs.nixlore.dev> <237648.patch.fabbfd646e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237648#discussion_r1229539280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -37,34 +39,40 @@ in
>  
>  assert cudaSupport -> lib.versionAtLeast cudatoolkit.version "11.1";
>  assert cudaSupport -> lib.versionAtLeast cudnn.version "8.2";
> +assert cudaSupport -> stdenv.isLinux;

```suggestion
assert cudaSupport -> lib.versionAtLeast cudatoolkit.version "11.1" && lib.versionAtLeast cudnn.version "8.2" && stdenv.isLinux;
```
