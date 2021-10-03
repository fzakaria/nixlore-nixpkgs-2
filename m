From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serd + sord: support cross-compilation
Date: Sun, 03 Oct 2021 02:41:14 +0000
Message-ID: <140292.rc720757985@nixpkgs.nixlore.dev>
In-Reply-To: <140292.patch.b7799ce5b0f1@nixpkgs.nixlore.dev>
References: <140292@nixpkgs.nixlore.dev> <140292.patch.b7799ce5b0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140292#discussion_r720757985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sord/default.nix b/pkgs/development/libraries/sord/default.nix
> @@ -13,9 +13,15 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  preConfigure = ''
> +    export PKGCONFIG="$PKG_CONFIG"
> +  '';
> +
> +
>    nativeBuildInputs = [ pkg-config python3 wafHook ];

```suggestion
  '';

  nativeBuildInputs = [ pkg-config python3 wafHook ];
```
