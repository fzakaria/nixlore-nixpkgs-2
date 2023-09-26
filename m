From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atlauncher: 3.4.30.0 -> 3.4.34.0
Date: Tue, 26 Sep 2023 11:26:09 +0000
Message-ID: <257299.rc1337055616@nixpkgs.nixlore.dev>
In-Reply-To: <257299.patch.dd414eadf576@nixpkgs.nixlore.dev>
References: <257299@nixpkgs.nixlore.dev> <257299.patch.dd414eadf576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257299#discussion_r1337055616
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/atlauncher/default.nix b/pkgs/games/atlauncher/default.nix
> @@ -30,17 +35,17 @@ stdenv.mkDerivation (finalAttrs: {
>          --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" ${
>              lib.strings.optionalString withSteamRun ''--run "${steamrun} \\"''
>            }
> +
> +      mkdir -p $out/share/icons/hicolor/128x128/apps
> +      cp ${finalAttrs.icon} $out/share/icons/hicolor/128x128/apps/${finalAttrs.pname}.png

```suggestion
      cp $ICON $out/share/icons/hicolor/128x128/apps/${finalAttrs.pname}.png
```

Makes it overridable
