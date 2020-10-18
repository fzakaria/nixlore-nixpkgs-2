From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: fix static build
Date: Sun, 18 Oct 2020 21:12:00 +0000
Message-ID: <100906.rc507214223@nixpkgs.nixlore.dev>
In-Reply-To: <100906.rc507177930@nixpkgs.nixlore.dev>
References: <100906@nixpkgs.nixlore.dev> <100906.rc507177930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100906#discussion_r507214223
X-GitHub-Login: aneeshusa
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

That's a really great explanation, I learned something new today about how `pkg-config` works. As `openssh` maintainer I would agree the current state of the PR doesn't look like the right way to solve things but no idea what the right approach is so thanks for stepping in and posting @nh2!
