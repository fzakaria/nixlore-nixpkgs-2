From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odafileconverter: init at 21.7.0.0
Date: Tue, 25 Aug 2020 12:59:16 +0000
Message-ID: <95392.rc476428637@nixpkgs.nixlore.dev>
In-Reply-To: <95392.patch.0ab4ca0b4939@nixpkgs.nixlore.dev>
References: <95392@nixpkgs.nixlore.dev> <95392.patch.0ab4ca0b4939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95392#discussion_r476428637
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/odafileconverter/default.nix b/pkgs/applications/graphics/odafileconverter/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  fixupPhase = ''
> +    echo "setting interpreter"
> +    patchelf --set-interpreter "''$(cat $NIX_CC/nix-support/dynamic-linker)" $out/libexec/ODAFileConverter
> +    patchelf --set-rpath '${rpath}' $out/libexec/ODAFileConverter
> +    wrapQtApp $out/libexec/ODAFileConverter
> +    mv $out/libexec/ODAFileConverter $out/bin
> +
> +    find $out/libexec -type f | while read file; do

Maybe consider adding `-executable`, to be more resilient towards future changes?
