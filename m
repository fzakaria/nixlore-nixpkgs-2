From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtheora: Fix compilation when MACOSX_DEPLOYMENT_TARGET=11
Date: Wed, 31 Mar 2021 11:01:12 +0000
Message-ID: <118132.rc604799828@nixpkgs.nixlore.dev>
In-Reply-To: <118132.patch.ce52305bd858@nixpkgs.nixlore.dev>
References: <118132@nixpkgs.nixlore.dev> <118132.patch.ce52305bd858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118132#discussion_r604799828
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtheora/default.nix b/pkgs/development/libraries/libtheora/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" "devdoc" ];
>    outputDoc = "devdoc";
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config automake autoconf libtool ];

```suggestion
  nativeBuildInputs = [ pkg-config autoreconfHook ];
```
