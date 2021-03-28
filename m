From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] strawberry: 0.9.1 -> 0.9.2
Date: Sun, 28 Mar 2021 22:03:53 +0000
Message-ID: <117889.rc602939263@nixpkgs.nixlore.dev>
In-Reply-To: <117889.patch.8c64e76ba244@nixpkgs.nixlore.dev>
References: <117889@nixpkgs.nixlore.dev> <117889.patch.8c64e76ba244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117889#discussion_r602939263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/strawberry/default.nix b/pkgs/applications/audio/strawberry/default.nix
> @@ -77,7 +76,12 @@ mkDerivation rec {
>    ])
>    ++ lib.optional withVlc libvlc;
>  
> -  nativeBuildInputs = [ cmake ninja pkg-config qttools ];
> +  nativeBuildInputs = [
> +    cmake ninja pkg-config qttools
> +  ]
> +  ++ lib.optionals stdenv.isLinux [

```suggestion
  ] ++ lib.optionals stdenv.isLinux [
```
