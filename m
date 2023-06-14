From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Wed, 14 Jun 2023 12:42:04 +0000
Message-ID: <227145.rc1229553184@nixpkgs.nixlore.dev>
In-Reply-To: <227145.patch.f0f7e3db76fd@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.patch.f0f7e3db76fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1229553184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/bin.nix b/pkgs/development/python-modules/jaxlib/bin.nix
> @@ -38,56 +38,24 @@ in
> [...]
> -      (
> -        cpuSrcs."${stdenv.hostPlatform.system}"
> -          or (throw "jaxlib-bin is not supported on ${stdenv.hostPlatform.system}")
> -      ) else gpuSrc;
> +    let pyVerNoDot = lib.replaceStrings [ "." ] [ "" ] python.pythonVersion;
> +        unsupported = throw "Unsupported system";
> +        srcs = (import ./binary-hashes.nix version)."${stdenv.system}-${pyVerNoDot}${lib.optionalString cudaSupport "-cuda"}" or unsupported;
> +    in

```suggestion
    let
      pyVerNoDot = lib.replaceStrings [ "." ] [ "" ] python.pythonVersion;
      unsupported = throw "Unsupported system";
      srcs = (import ./binary-hashes.nix version)."${stdenv.system}-${pyVerNoDot}${lib.optionalString cudaSupport "-cuda"}" or unsupported;
);
    in
```
