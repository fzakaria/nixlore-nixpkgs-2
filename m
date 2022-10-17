From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circumflex: init at 2.6
Date: Mon, 17 Oct 2022 09:41:09 +0000
Message-ID: <196149.rc996842272@nixpkgs.nixlore.dev>
In-Reply-To: <196149.rc996830492@nixpkgs.nixlore.dev>
References: <196149@nixpkgs.nixlore.dev> <196149.rc996830492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196149#discussion_r996842272
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/circumflex/default.nix b/pkgs/applications/networking/circumflex/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "2.6";
> +    sha256 = "sha256-pcY2PXiOazKAi8mAAbmftXDae01fcUw/u9JPOHQVclI=";
> +  };
> +
> +  subPackage=".";
> +  vendorHash = "sha256-rF1Hu4Pf9AF2MTx4GAPmzSn0M38uTxPS1bsAkO23SdI=";
> +
> +  buildInputs = [ less ];

Not quite. `buildInputs` will be available in the build sandbox, but are not automatically made available at runtime - anything used at runtime needs to refer to the full store path. It looks like the application expects to find `less` in PATH (and also `clear`, which is part of `ncurses`), so it probably needs to be wrapped using [`wrapProgram`](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper).
