From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockerTools.buildLayeredImage: Fix cross compilation
Date: Thu, 19 Nov 2020 14:21:13 +0000
Message-ID: <104271.rc526923524@nixpkgs.nixlore.dev>
In-Reply-To: <104271.patch.8a3b33baed94@nixpkgs.nixlore.dev>
References: <104271@nixpkgs.nixlore.dev> <104271.patch.8a3b33baed94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104271#discussion_r526923524
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -56,6 +57,15 @@ let
> [...]
> +  # Map nixpkgs architecture to Docker notation
> +  getArch = nixSystem: {
> +    aarch64-linux = "arm64v8";
> +    armv7l-linux = "arm32v7";
> +    x86_64-linux = "amd64";
> +    powerpc64le-linux = "ppc64le";
> +    i686-linux = "i386";
> +  }.${nixSystem};

```suggestion
  }.${nixSystem} or "Can't map Nix system ${nixSystem} to Docker architecture notation. Please check that your input and your requested build are correct or update the mapping in Nixpkgs.";
```
