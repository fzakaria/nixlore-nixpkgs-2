From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] ctrlr: init at 5.3.201
Date: Fri, 20 Nov 2020 23:11:36 +0000
Message-ID: <104396.rc528018321@nixpkgs.nixlore.dev>
In-Reply-To: <104396.patch.2d47131a3fec@nixpkgs.nixlore.dev>
References: <104396@nixpkgs.nixlore.dev> <104396.patch.2d47131a3fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104396#discussion_r528018321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ctrlr/default.nix b/pkgs/applications/audio/ctrlr/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      --replace "%REVISION%" "${version}" \
> +      --replace "%REVISION_DATE%" ""
> +    substituteInPlace Builds/Generated/Linux/Standalone/Makefile \
> +      --replace "libbfd-\$(ARCH).a" "-lbfd" --replace "libiberty-\$(ARCH).a" "-liberty"
> +    substituteInPlace Juce/modules/juce_gui_basics/native/juce_linux_FileChooser.cpp \
> +      --replace '"which' '"${which}/bin/which' \
> +      --replace '"zenity' '"${zenity}/bin/zenity'
> +    (cd Builds/Generated/Linux/Standalone && make -j$NIX_BUILD_CORES $makeFlags)

Please avoid subshells and use ``cd ././.`` and ``cd ..`` or ``pushd`` and ``popd``.
