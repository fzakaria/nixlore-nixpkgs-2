From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 20:56:23 +0000
Message-ID: <109461.rc558588205@nixpkgs.nixlore.dev>
In-Reply-To: <109461.patch.ec1830e696fc@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.patch.ec1830e696fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558588205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/plugins/bluespec.nix b/pkgs/development/compilers/yosys/plugins/bluespec.nix
> @@ -0,0 +1,32 @@
> [...]
> +  doCheck = true;
> +  makeFlags = [
> +    "PREFIX=$(out)/share/yosys/plugins"
> +    "STATIC_BSC_PATH=${bluespec}/bin/bsc"
> +    "STATIC_BSC_LIBDIR=${bluespec}/lib"
> +  ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

You should no longer do this by a recent change in the contributing guide.
