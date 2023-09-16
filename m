From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashprint: init at 5.7.1
Date: Sat, 16 Sep 2023 22:27:43 +0000
Message-ID: <254428.rc1328015971@nixpkgs.nixlore.dev>
In-Reply-To: <254428.patch.d453259932c0@nixpkgs.nixlore.dev>
References: <254428@nixpkgs.nixlore.dev> <254428.patch.d453259932c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254428#discussion_r1328015971
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flashprint/default.nix b/pkgs/applications/misc/flashprint/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  qtWrapperArgs = [ "--prefix QT_QPA_PLATFORM : xcb" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv etc usr/* $out
> +    ln -s $out/share/FlashPrint5/FlashPrint $out/bin/flashprint
> +    sed -i "/^Exec=/ c Exec=$out/bin/flashprint" $out/share/applications/FlashPrint5.desktop
> +  '';

```suggestion
    sed -i "/^Exec=/ c Exec=$out/bin/flashprint" $out/share/applications/FlashPrint5.desktop

    runHook postInstall
  '';
```
