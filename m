From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sun, 12 Jul 2020 12:00:24 +0000
Message-ID: <92936.rc453307536@nixpkgs.nixlore.dev>
In-Reply-To: <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
References: <92936@nixpkgs.nixlore.dev> <92936.patch.e4029c34fcf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92936#discussion_r453307536
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubikey-agent/default.nix b/pkgs/tools/security/yubikey-agent/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  buildInputs =
> +    lib.optional stdenv.isLinux (lib.getDev pcsclite)
> +    ++ lib.optional stdenv.isDarwin (darwin.apple_sdk.frameworks.PCSC);
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  overrideModAttrs = (_: {
> +    # patch go-piv to read PCSC headers from the right place

Please link to https://github.com/go-piv/piv-go/pull/75 here, so we know this will eventually get fixed and can be removed.
