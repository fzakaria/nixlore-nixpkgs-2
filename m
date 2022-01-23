From: "gruve-p" <gruve-p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Groestlcoin: init at 22.0
Date: Sun, 23 Jan 2022 18:15:34 +0000
Message-ID: <156184.rc790311977@nixpkgs.nixlore.dev>
In-Reply-To: <156184.rc790311643@nixpkgs.nixlore.dev>
References: <156184@nixpkgs.nixlore.dev> <156184.rc790311643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156184#discussion_r790311977
X-GitHub-Login: gruve-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/groestlcoin/default.nix b/pkgs/applications/blockchains/groestlcoin/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  ];
> +
> +  checkInputs = [ python3 ];
> +
> +  checkFlags = [ "LC_ALL=en_US.UTF-8" ]
> +    # QT_PLUGIN_PATH needs to be set when executing QT, which is needed when testing Groestlcoin's GUI.
> +    # See also https://github.com/NixOS/nixpkgs/issues/24256
> +    ++ optional withGui "QT_PLUGIN_PATH=${qtbase}/${qtbase.qtPluginPrefix}";

I could potentially change `optionals` to `lib.optionals` (and `optional` to `lib.optional`) to apply your suggested change (https://github.com/NixOS/nixpkgs/pull/156184#discussion_r790214532) but unsure if other places need with lib also.
