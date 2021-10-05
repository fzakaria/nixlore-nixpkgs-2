From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-media-driver: fix i686 build, add SuperSandro2000 as maintainer
Date: Tue, 05 Oct 2021 08:26:56 +0000
Message-ID: <140484.rc722006940@nixpkgs.nixlore.dev>
In-Reply-To: <140484.patch.e7c126fba7b1@nixpkgs.nixlore.dev>
References: <140484@nixpkgs.nixlore.dev> <140484.patch.e7c126fba7b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140484#discussion_r722006940
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-media-driver/default.nix b/pkgs/development/libraries/intel-media-driver/default.nix
> @@ -11,19 +18,28 @@ stdenv.mkDerivation rec {
> [...]
> +    owner = "intel";
> +    repo = "media-driver";
> +    rev = "intel-media-${version}";
>      sha256 = "1ch1bvqg6p0i7ahblhy0h9c43y2mfhqb25v1s344iqsrywwcpzzr";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # fix platform detection
    (fetchpatch {
```
