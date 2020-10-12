From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo-geth: init at 2020.09.04
Date: Mon, 12 Oct 2020 17:34:38 +0000
Message-ID: <98726.rc503439193@nixpkgs.nixlore.dev>
In-Reply-To: <98726.patch.d277dc65a1f3@nixpkgs.nixlore.dev>
References: <98726@nixpkgs.nixlore.dev> <98726.patch.d277dc65a1f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98726#discussion_r503439193
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/turbo-geth.nix b/pkgs/applications/blockchains/turbo-geth.nix
> @@ -0,0 +1,52 @@
> [...]
> +  overrideModAttrs = (_: {
> +    postBuild = ''
> +      cp -r --reflink=auto ${usb}/libusb vendor/github.com/karalabe/usb
> +      cp -r --reflink=auto ${usb}/hidapi vendor/github.com/karalabe/usb
> +      cp -r --reflink=auto ${evmc}/include vendor/github.com/ethereum/evmc/v7
> +      cp -r --reflink=auto ${evmc}/lib vendor/github.com/ethereum/evmc/v7
> +    '';
> +  });

Just curios, are you aware of `runVend`? https://nixos.org/manual/nixpkgs/unstable/#ex-buildGoModule-2
