From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scdoc: fix build with clang 16
Date: Fri, 06 Oct 2023 22:16:52 +0000
Message-ID: <259276.rc1349362124@nixpkgs.nixlore.dev>
In-Reply-To: <259276.patch.69ab141db480@nixpkgs.nixlore.dev>
References: <259276@nixpkgs.nixlore.dev> <259276.patch.69ab141db480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259276#discussion_r1349362124
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/scdoc/default.nix b/pkgs/tools/typesetting/scdoc/default.nix
> @@ -20,6 +20,10 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      substituteInPlace Makefile \
>        --replace "-static" ""
> +    substituteInPlace include/str.h \
> +      --replace "struct str *str_create();" "struct str *str_create(void);"
> +    substituteInPlace src/string.c \
> +      --replace "struct str *str_create() {" "struct str *str_create(void) {"

This is fixed upstream in https://git.sr.ht/~sircmpwn/scdoc/commit/1923fb61cd71182f05d029f280d056b21f66e8a0.
