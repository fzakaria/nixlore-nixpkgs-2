From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qcad 3.25.2.0
Date: Sat, 19 Sep 2020 20:41:29 +0000
Message-ID: <98290.rc491520581@nixpkgs.nixlore.dev>
In-Reply-To: <98290.patch.2f934a967c67@nixpkgs.nixlore.dev>
References: <98290@nixpkgs.nixlore.dev> <98290.patch.2f934a967c67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98290#discussion_r491520581
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix
> @@ -61,6 +61,9 @@ mkDerivationWith stdenv.mkDerivation rec {
>      cp -r plugins $out/lib/plugins
>      cp -r patterns $out/lib/patterns
>  
> +    # workaround to fix the library browser:
> +    cp -r ${qt5.qtbase}/${qt5.qtbase.qtPluginPrefix}/sqldrivers $out/lib/plugins

How about making a symlink, to save some disk space?
