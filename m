From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: fix static build
Date: Mon, 19 Oct 2020 02:32:42 +0000
Message-ID: <100906.rc507373867@nixpkgs.nixlore.dev>
In-Reply-To: <100906.rc507177930@nixpkgs.nixlore.dev>
References: <100906@nixpkgs.nixlore.dev> <100906.rc507177930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100906#discussion_r507373867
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

@nh2 Thank you for review.

Unfortunately, openssh build system does not understand concept of static build, so I had to fall back on sed. Libedit was quite simple, since it used pkg-config, so I just replaced all calls to pkg-config with `pkg-config --static`.

Kerberos was harder. Despite library providing pkg-config files, build system uses either own shell code to figure out compiler flags. I added "kerberos.dev" into build inputs, so configure script control flow into the  branch which is simpler to patch.
