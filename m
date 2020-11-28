From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: fix static build
Date: Sat, 28 Nov 2020 18:03:13 +0000
Message-ID: <100906.rc532089146@nixpkgs.nixlore.dev>
In-Reply-To: <100906.rc507177930@nixpkgs.nixlore.dev>
References: <100906@nixpkgs.nixlore.dev> <100906.rc507177930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100906#discussion_r532089146
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -72,6 +72,18 @@ stdenv.mkDerivation rec {
> [...]
> +  # During static build, configure flag fails to recognize "libedit",
> +  # since it uses "pkg-config" which reports "-ledit" LDFLAGS, while
> +  # "-ledit -lncurses" actually needed (this is what used if pkg-config
> +  # is not available). Not sure why it works during dynamic build.
> +  #
> +  #     ~kaction
> +  + optionalString stdenv.hostPlatform.isStatic ''
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -lncurses"

Oops, pushed wrong branch. No, it is possible to get things working without NIX_LDFLAGS.
