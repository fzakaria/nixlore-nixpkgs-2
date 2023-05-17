From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: Add aarch64-darwin target
Date: Wed, 17 May 2023 01:05:03 +0000
Message-ID: <232103.rc1195823439@nixpkgs.nixlore.dev>
In-Reply-To: <232103.patch.5907564df065@nixpkgs.nixlore.dev>
References: <232103@nixpkgs.nixlore.dev> <232103.patch.5907564df065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232103#discussion_r1195823439
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
> @@ -24,10 +24,17 @@ in stdenv.mkDerivation rec {
>    src =
>      if stdenv.isDarwin
>      then
> -    fetchurl {
> -      url = "https://github.com/${pname}/${pname}/releases/download/v${version}/macos.tar.gz";
> -      sha256 = "1xxg79rlf7li9f73wdbwif1dyy4hnzpypy6wx4zbnvap53habq9f";
> -    }
> +      (if stdenv.system == "aarch64-darwin"

This should probably be

```suggestion
      (if stdenv.isAarch64
```
