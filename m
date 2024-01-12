From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutar: make reproducible by default
Date: Fri, 12 Jan 2024 21:14:59 +0000
Message-ID: <107251.rc1450930200@nixpkgs.nixlore.dev>
In-Reply-To: <107251.rc1450926532@nixpkgs.nixlore.dev>
References: <107251@nixpkgs.nixlore.dev> <107251.rc1450926532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107251#discussion_r1450930200
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/gnutar/default.nix b/pkgs/tools/archivers/gnutar/default.nix
> @@ -24,33 +30,49 @@ stdenv.mkDerivation rec {
>    # gnutar tries to call into gettext between `fork` and `exec`,
>    # which is not safe on darwin.
>    # see http://article.gmane.org/gmane.os.macosx.fink.devel/21882
> -  postPatch = lib.optionalString stdenv.isDarwin ''
> +  postPatch = lib.optionals stdenv.isDarwin ''

I reverted it, however, there are occurences of `postPatch = lib.optionals ` in `nixpkgs`. Maybe we should also fix them.
