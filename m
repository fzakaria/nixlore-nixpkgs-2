From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odafileconverter: init at 21.7.0.0
Date: Tue, 25 Aug 2020 12:52:55 +0000
Message-ID: <95392.rc476423646@nixpkgs.nixlore.dev>
In-Reply-To: <95392.patch.0ab4ca0b4939@nixpkgs.nixlore.dev>
References: <95392@nixpkgs.nixlore.dev> <95392.patch.0ab4ca0b4939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95392#discussion_r476423646
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/odafileconverter/default.nix b/pkgs/applications/graphics/odafileconverter/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cp -vr $sourceRoot/usr/bin/ODAFileConverter_${version} $out/libexec
> +    cp -vr $sourceRoot/usr/share $out/share
> +  '';
> +
> +  dontWrapQtApps = true;
> +  fixupPhase = ''
> +    echo "setting interpreter"
> +    patchelf --set-interpreter "''$(cat $NIX_CC/nix-support/dynamic-linker)" $out/libexec/ODAFileConverter

I'm surprised about these `''`, are they correct? `$(` does not require escaping AFAIR, so I wonder how this ends up working… maybe this statement is actually overridden by some other change below?
