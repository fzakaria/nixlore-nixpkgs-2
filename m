From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `haskellPackages.basement`: fix build on `i686-linux`
Date: Sun, 28 May 2023 07:54:18 +0000
Message-ID: <234433.rc1208411522@nixpkgs.nixlore.dev>
In-Reply-To: <234433.patch.83f6c2617c66@nixpkgs.nixlore.dev>
References: <234433@nixpkgs.nixlore.dev> <234433.patch.83f6c2617c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234433#discussion_r1208411522
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -209,6 +209,22 @@ self: super: {
> [...]
> +  # all the GHC versions we want to fix. So the actual patch file is modified
> +  # to also affect those other versions.
> +  #
> +  # The patch applies, but does not compile, on non-32-bit systems.
> +  #
> +  # This patch can be removed once the above issue is closed and the fix is
> +  # available on Hackage (and Nixpkgs.)
> +  basement = if pkgs.stdenv.isi686

In theory, are there i686 systems where this patch shouldn't apply?  Like, non-linux?  I'm not very familiar with all the other architectures that nixpkgs commonly supports.
