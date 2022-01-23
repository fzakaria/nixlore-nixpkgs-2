From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Groestlcoin: init at 22.0
Date: Sun, 23 Jan 2022 21:05:39 +0000
Message-ID: <156184.rc790331029@nixpkgs.nixlore.dev>
In-Reply-To: <156184.rc790311643@nixpkgs.nixlore.dev>
References: <156184@nixpkgs.nixlore.dev> <156184.rc790311643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156184#discussion_r790331029
X-GitHub-Login: SuperSandro2000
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

If you run nix-build you will get an error for all missing libs.
