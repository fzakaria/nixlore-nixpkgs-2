From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: apply patch to fix delay_span_bug ICE
Date: Sun, 05 Feb 2023 17:38:22 +0000
Message-ID: <214792.rc1096755728@nixpkgs.nixlore.dev>
In-Reply-To: <214792.patch.5c9bcdf21f2c@nixpkgs.nixlore.dev>
References: <214792@nixpkgs.nixlore.dev> <214792.patch.5c9bcdf21f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214792#discussion_r1096755728
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_67.nix b/pkgs/development/compilers/rust/1_67.nix
> @@ -66,6 +66,12 @@ import ./default.nix {
>        url = "https://github.com/rust-lang/rust/commit/de363d54c40a378717881240e719f5f7223ba376.patch";
>        hash = "sha256-3Xb803LZUZ1dldxGJ65Iw6gg1V1K827OB/0b32GqilU=";
>      })
> +    (fetchpatch {
> +      name = "re-erased-regions-are-local.patch";
> +      url = "https://github.com/rust-lang/rust/commit/9d110847ab7f6aef56a8cd20cb6cea4fbcc51cd9.patch";
> +      excludes = [ "*tests/*" ];

Should I mention why this is done? (Tests aren't included in rustc source tarballs.)
