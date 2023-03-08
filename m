From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gutenprint: enable strictDeps
Date: Wed, 08 Mar 2023 12:02:52 +0000
Message-ID: <219309.rc1129323826@nixpkgs.nixlore.dev>
In-Reply-To: <219309.patch.1649603f9f76@nixpkgs.nixlore.dev>
References: <219309@nixpkgs.nixlore.dev> <219309.patch.1649603f9f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219309#discussion_r1129323826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/gutenprint/default.nix b/pkgs/misc/drivers/gutenprint/default.nix
> @@ -14,7 +14,8 @@ stdenv.mkDerivation rec {
>      sha256 = "0s0b14hjwvbxksq7af5v8z9g2rfqv9jdmxd9d81m57f5mh6rad0p";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper pkg-config ];
> +  strictDeps = true;
> +  nativeBuildInputs = [ makeWrapper pkg-config ] ++ lib.optionals cupsSupport [ cups ];

```suggestion
  nativeBuildInputs = [ makeWrapper pkg-config ]
    ++ lib.optional cupsSupport cups; # for cups-config
```
