From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils, ntfs3g: don't pull in `kmod` on darwin
Date: Sun, 24 Jul 2022 19:13:08 +0000
Message-ID: <182720.rc928300767@nixpkgs.nixlore.dev>
In-Reply-To: <182720.patch.ab4d64dd741d@nixpkgs.nixlore.dev>
References: <182720@nixpkgs.nixlore.dev> <182720.patch.ab4d64dd741d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182720#discussion_r928300767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pciutils/default.nix b/pkgs/tools/system/pciutils/default.nix
> @@ -14,8 +14,10 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ zlib kmod which ] ++
> -    lib.optional stdenv.hostPlatform.isDarwin IOKit;
> +  buildInputs = [ zlib ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ kmod ]
> +    ++ [ which ]
> +    ++ lib.optional stdenv.hostPlatform.isDarwin IOKit;
>  
>    preConfigure = if stdenv.cc.isGNU then null else ''

```suggestion
  preConfigure = lib.optionalString (!stdenv.cc.isGNU) ''
```
