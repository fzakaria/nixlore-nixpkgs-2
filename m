From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {ibus,fcitx5}-rime: Refactor RIME data support
Date: Sun, 02 Apr 2023 05:16:52 +0000
Message-ID: <224042.rc1155241143@nixpkgs.nixlore.dev>
In-Reply-To: <224042.rc1155154534@nixpkgs.nixlore.dev>
References: <224042@nixpkgs.nixlore.dev> <224042.rc1155154534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224042#discussion_r1155241143
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-rime/default.nix
> @@ -22,15 +24,18 @@ stdenv.mkDerivation rec {
> [...]
> -                 'DESTINATION "''${CMAKE_INSTALL_DATADIR}/rime-data"'
> +  rimeDataDrv = symlinkJoin {
> +    name = "ibus-rime-data";
> +    paths = rimeDataPkgs;
> +  };
> +
> +  postInstall = ''
> +    cp -r "$rimeDataDrv/share/rime-data/." $out/share/rime-data/

@SuperSandro2000
Why using string interpolation even though it's passed as mkDerivation args? This will makes `.overrideAttrs` harder, when `.override` is not suitable.
