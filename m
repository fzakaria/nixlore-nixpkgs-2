From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Mon, 15 Feb 2021 21:13:03 +0000
Message-ID: <113230.rc576424673@nixpkgs.nixlore.dev>
In-Reply-To: <113230.patch.79302551aad7@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev> <113230.patch.79302551aad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#discussion_r576424673
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/bootstrap.nix b/pkgs/development/compilers/go/bootstrap.nix
> @@ -1,17 +1,35 @@
> [...]
> +
> +  toGoPlatform = platform: "${toGoKernel platform}-${toGoCPU platform}";
> +
> +  platform = toGoPlatform stdenv.hostPlatform;
>  in
> -  go_bootstrap
> +stdenv.mkDerivation rec {
> +  name = "go-${version}-${platform}-binary";

```suggestion
  name = "go-${version}-${platform}-bootstrap";
```
