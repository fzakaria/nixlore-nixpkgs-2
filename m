From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mxnet: allow to compile without sse/f16c
Date: Fri, 15 Jul 2022 14:35:28 +0000
Message-ID: <162981.rc922228927@nixpkgs.nixlore.dev>
In-Reply-To: <162981.patch.7c553159b3e3@nixpkgs.nixlore.dev>
References: <162981@nixpkgs.nixlore.dev> <162981.patch.7c553159b3e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162981#discussion_r922228927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
> @@ -38,8 +43,12 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals cudaSupport [ cudatoolkit nvidia_x11 ]
>      ++ lib.optional cudnnSupport cudnn;
>  
> +  # https://github.com/apache/incubator-mxnet/blob/v1.x/config/
>    cmakeFlags =

```suggestion
  cmakeFlags = [
```
