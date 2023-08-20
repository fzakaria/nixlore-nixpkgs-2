From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] miru: init at 3.11.6
Date: Sun, 20 Aug 2023 22:25:33 +0000
Message-ID: <238429.rc1299444149@nixpkgs.nixlore.dev>
In-Reply-To: <238429.patch.0259a10d7724@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev> <238429.patch.0259a10d7724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429#discussion_r1299444149
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    ''
> +      mkdir -p "$out/share/applications"
> +      mkdir -p "$out/share/lib/miru"
> +      cp -r ${contents}/{locales,resources} "$out/share/lib/miru"
> +      cp -r ${contents}/usr/* "$out"
> +      cp "${contents}/${pname}.desktop" "$out/share/applications/"
> +      substituteInPlace $out/share/applications/${pname}.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
> +    '';

```suggestion
  extraInstallCommands = let
    contents = appimageTools.extractType2 { name = "linux-Miru-${version}.AppImage"; inherit src; };
  in ''
    mkdir -p "$out/share/applications"
    mkdir -p "$out/share/lib/miru"
    cp -r ${contents}/{locales,resources} "$out/share/lib/miru"
    cp -r ${contents}/usr/* "$out"
    cp "${contents}/${pname}.desktop" "$out/share/applications/"
    substituteInPlace $out/share/applications/${pname}.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
  '';
```
