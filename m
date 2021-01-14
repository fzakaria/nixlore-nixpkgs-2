From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt: fix themes and translations
Date: Thu, 14 Jan 2021 05:38:07 +0000
Message-ID: <109324.rc557054655@nixpkgs.nixlore.dev>
In-Reply-To: <109324.patch.b6779d541a87@nixpkgs.nixlore.dev>
References: <109324@nixpkgs.nixlore.dev> <109324.patch.b6779d541a87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109324#discussion_r557054655
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/liblxqt/default.nix b/pkgs/desktops/lxqt/liblxqt/default.nix
> @@ -41,6 +41,11 @@ mkDerivation rec {
>  
>    postPatch = ''
>      sed -i "s|\''${POLKITQT-1_POLICY_FILES_INSTALL_DIR}|''${out}/share/polkit-1/actions|" CMakeLists.txt
> +    # convert name of wrapped binary, e.g. .lxqt-whatever-wrapped to the original name, e.g. lxqt-whatever so binaries can find their resources
> +    substituteInPlace lxqtapplication.cpp \
> +        --replace 'QFileInfo(applicationFilePath()).fileName()' 'QFileInfo(applicationFilePath()).fileName().mid(1).chopped(8)'
> +    substituteInPlace lxqttranslator.cpp \

Since we have automatic updates it would be better to make this a patch to make it fail more obviously if it no longer matches.
