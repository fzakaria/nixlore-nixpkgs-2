From: "gruve-p" <gruve-p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Groestlcoin: init at 22.0
Date: Sun, 23 Jan 2022 18:48:35 +0000
Message-ID: <156184.rc790315681@nixpkgs.nixlore.dev>
In-Reply-To: <156184.rc790315224@nixpkgs.nixlore.dev>
References: <156184@nixpkgs.nixlore.dev> <156184.rc790315224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156184#discussion_r790315681
X-GitHub-Login: gruve-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/groestlcoin/default.nix b/pkgs/applications/blockchains/groestlcoin/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  checkFlags = [ "LC_ALL=en_US.UTF-8" ]
> +    # QT_PLUGIN_PATH needs to be set when executing QT, which is needed when testing Groestlcoin's GUI.
> +    # See also https://github.com/NixOS/nixpkgs/issues/24256
> +    ++ optional withGui "QT_PLUGIN_PATH=${qtbase}/${qtbase.qtPluginPrefix}";
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {

This would be needed also to apply your suggested change (https://github.com/NixOS/nixpkgs/pull/156184#discussion_r790214532).
