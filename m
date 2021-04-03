From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qcad: 3.26.0.1 -> 3.26.1.0
Date: Sat, 03 Apr 2021 15:33:14 +0000
Message-ID: <118397.rc606677463@nixpkgs.nixlore.dev>
In-Reply-To: <118397.patch.525b8a0cd2a6@nixpkgs.nixlore.dev>
References: <118397@nixpkgs.nixlore.dev> <118397.patch.525b8a0cd2a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118397#discussion_r606677463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix
> @@ -65,13 +65,25 @@ mkDerivationWith stdenv.mkDerivation rec {
> [...]
> +    ln -s -t $out/lib/plugins ${qtbase}/${qtbase.qtPluginPrefix}/printsupport
> +
> +    rm -r $out/lib/plugins/imageformats
> +    ln -s -t $out/lib/plugins ${qtbase}/${qtbase.qtPluginPrefix}/imageformats
> +
>      install -Dm644 scripts/qcad_icon.svg $out/share/icons/hicolor/scalable/apps/qcad.svg
>  
> +    install -Dm444 -t $out/share/man/man1 qcad.1

Please use installManPage.
