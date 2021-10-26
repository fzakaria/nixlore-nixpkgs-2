From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-casts: init at 0.5.0
Date: Tue, 26 Oct 2021 21:37:17 +0000
Message-ID: <142670.rc736941084@nixpkgs.nixlore.dev>
In-Reply-To: <142670.patch.65253522a929@nixpkgs.nixlore.dev>
References: <142670@nixpkgs.nixlore.dev> <142670.patch.65253522a929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142670#discussion_r736941084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pocket-casts/default.nix b/pkgs/applications/audio/pocket-casts/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    mv $out/share/icons/hicolor/0x0 $out/share/icons/hicolor/256x256
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    substituteInPlace $out/share/applications/pocket-casts.desktop --replace '"/opt/Pocket Casts/pocket-casts"' $out/bin/pocket-casts
> +    substituteInPlace $out/share/applications/pocket-casts.desktop --replace '/usr/share/icons/hicolor/0x0/apps/pocket-casts.png' "pocket-casts"

```suggestion
    substituteInPlace $out/share/applications/pocket-casts.desktop \
      --replace '"/opt/Pocket Casts/pocket-casts"' $out/bin/pocket-casts \
      --replace '/usr/share/icons/hicolor/0x0/apps/pocket-casts.png' "pocket-casts"
```
