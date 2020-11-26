From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 26 Nov 2020 12:05:08 +0000
Message-ID: <105026.rc530983354@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r530983354
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -19,6 +19,7 @@ let lib = import ../../../lib; in lib.makeOverridable (
>  , setupScript ? ./setup.sh
>  
>  , extraNativeBuildInputs ? []
> +, extraNativeBuildInputsPostStrip ? [] # TODO: this is terrible

Exactly what the comment says. Signing has a dependency on `codesign_allocate`, which is prefixed with the `targetPrefix`, so it needs some way to know the prefix. The other files in this list use the variables introduced in the bintools setup hook, for example `strip.sh` uses `$STRIP`.
