From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: add a .desktop item
Date: Thu, 05 Aug 2021 10:36:52 +0000
Message-ID: <132745.rc683335893@nixpkgs.nixlore.dev>
In-Reply-To: <132745.patch.686db53ada34@nixpkgs.nixlore.dev>
References: <132745@nixpkgs.nixlore.dev> <132745.patch.686db53ada34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132745#discussion_r683335893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
> @@ -16,16 +22,20 @@ in appimageTools.wrapType2 rec {
> [...]
> +  extraInstallCommands =
> +    let appimageContents = appimageTools.extractType2 { inherit name src; }; in
> +    ''
> +      install -Dm444 ${appimageContents}/unityhub.desktop -t $out/share/applications
> +      substituteInPlace $out/share/applications/unityhub.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${name}'
> +      install -m 444 -D ${appimageContents}/unityhub.png \
> +      $out/share/icons/hicolor/64x64/apps/unityhub.png

```suggestion
        $out/share/icons/hicolor/64x64/apps/unityhub.png
```
