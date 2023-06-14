From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jax/jaxlib upgrade
Date: Wed, 14 Jun 2023 19:16:24 +0000
Message-ID: <237648.rc1230062945@nixpkgs.nixlore.dev>
In-Reply-To: <237648.rc1229536139@nixpkgs.nixlore.dev>
References: <237648@nixpkgs.nixlore.dev> <237648.rc1229536139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237648#discussion_r1230062945
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -168,7 +169,7 @@ let
>        numpy
>        openssl
>        pkgs.flatbuffers
> -      protobuf
> +      pkgs.protobuf

good question! when attribute names in `pkgs` and `python3Packages` conflict, arguments evaluate to the `python3Packages` one. When we actually require the `pkgs` one, we have to specify as such. it looks odd at first but fwiw I am not introducing this pattern in this PR
