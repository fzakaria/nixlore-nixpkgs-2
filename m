From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] emacs: adapt substituteInPlace invocation to sync with upstream
Date: Wed, 19 Oct 2022 00:05:11 +0000
Message-ID: <193621.rc998811005@nixpkgs.nixlore.dev>
In-Reply-To: <193621.r1146653183@nixpkgs.nixlore.dev>
References: <193621@nixpkgs.nixlore.dev> <193621.r1146653183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193621#discussion_r998811005
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -67,7 +67,31 @@ let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation
> [...]
> +  patches = patches fetchpatch ++
> +            # TODO: This patch is written awkwardly because at the
> +            # time of writing, the defcustom for
> +            # native-comp-driver-options is set to a different value
> +            # in Emacs 28.2 as compared to Emacs 28-unstable and Emacs
> +            # 29.  Upon removing Emacs 28 from Nixpkgs, it is
> +            # recommended that we patch the defcustom directly,
> +            # instead of finding a suitable place afterward to setq.

The point of the patch is to break when upstream changes something. This way there is no point in using a patch.

If we're going to do patches, we need different patches for different versions.
