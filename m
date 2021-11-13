From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree: fix package
Date: Sat, 13 Nov 2021 18:21:53 +0000
Message-ID: <145738.rc748750684@nixpkgs.nixlore.dev>
In-Reply-To: <145738.patch.f745b93d86b5@nixpkgs.nixlore.dev>
References: <145738@nixpkgs.nixlore.dev> <145738.patch.f745b93d86b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145738#discussion_r748750684
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tree/default.nix b/pkgs/tools/system/tree/default.nix
> @@ -30,12 +30,12 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = ''
>      sed -i Makefile -e 's|^OBJS=|OBJS=$(EXTRA_OBJS) |'
> +    makeFlags+=("CC=$CC")

Shouldn't this be makeFlagsArray? I'm not 100% sure, but what I am sure about is that this doesn't seem to work as intended. Cross-compiling fails with `gcc not found`, which means that CC is probably not set to $CC.

Edit: changing this to makeFlagsArray works.
