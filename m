From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] katawa-shoujo: init at 1.3.1
Date: Sun, 05 Mar 2023 16:58:29 +0000
Message-ID: <214941.rc1125700211@nixpkgs.nixlore.dev>
In-Reply-To: <214941.patch.992b72241df5@nixpkgs.nixlore.dev>
References: <214941@nixpkgs.nixlore.dev> <214941.patch.992b72241df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214941#discussion_r1125700211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katawa-shoujo/default.nix b/pkgs/games/katawa-shoujo/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +  }.${stdenv.hostPlatform.system} or (throw "Don't know how to fetch source for ${stdenv.hostPlatform.system}!");
> +in
> +stdenv.mkDerivation rec {
> +  pname = "katawa-shoujo";
> +  version = "1.3.1";
> +
> +  src = fetchurl {
> +    url = "http://dl.katawa-shoujo.com/gold_${version}/%5b4ls%5d_katawa_shoujo_${version}-${srcDetails.urlSuffix}";

```suggestion
    url = "https://dl.katawa-shoujo.com/gold_${version}/%5b4ls%5d_katawa_shoujo_${version}-${srcDetails.urlSuffix}";
```
