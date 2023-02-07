From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: apply patch to fix delay_span_bug ICE
Date: Tue, 07 Feb 2023 14:35:11 +0000
Message-ID: <214792.rc1098744282@nixpkgs.nixlore.dev>
In-Reply-To: <214792.rc1096755728@nixpkgs.nixlore.dev>
References: <214792@nixpkgs.nixlore.dev> <214792.rc1096755728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214792#discussion_r1098744282
X-GitHub-Login: figsoda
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

github didn't give me a notification for some reason, I think it would be nice to mention that. I usually also link to the pull request, but it's up to you
