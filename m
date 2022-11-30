From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: change `substituteInPlace` invocation to an aligning patch
Date: Wed, 30 Nov 2022 19:22:41 +0000
Message-ID: <203787.rc1036360094@nixpkgs.nixlore.dev>
In-Reply-To: <203787.patch.8ede52a7c166@nixpkgs.nixlore.dev>
References: <203787@nixpkgs.nixlore.dev> <203787.patch.8ede52a7c166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203787#discussion_r1036360094
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -67,7 +67,35 @@ let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation
> [...]
> +                          # for people who use a pinned rev of the
> +                          # Emacs overlay.  Once Emacs 29 is stable,
> +                          # those people will probably switch to the
> +                          # release, so we can remove that branch at
> +                          # that time.
> +                          if lib.versionOlder version "29" || (lib.stringLength majorVersionStr == 8 && lib.versionOlder version "20221003")
> +                          then ./native-comp-driver-options-28.patch
> +                          else ./native-comp-driver-options.patch;

Emacs 29.0 is released. I doubt anyone is still using >1 month old development branch.
