From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: add .desktop file
Date: Thu, 11 Aug 2022 16:28:36 +0000
Message-ID: <181122.rc943683448@nixpkgs.nixlore.dev>
In-Reply-To: <181122.patch.fce6d3c3be96@nixpkgs.nixlore.dev>
References: <181122@nixpkgs.nixlore.dev> <181122.patch.fce6d3c3be96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181122#discussion_r943683448
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runescape-launcher/default.nix b/pkgs/games/runescape-launcher/default.nix
> @@ -103,6 +103,13 @@ in
> [...]
>      multiPkgs = pkgs: [ libGL ];
>      runScript = "runescape-launcher";
> +    extraInstallCommands = ''
> +      mkdir -p "$out/share/applications"
> +      cp ${runescape}/share/applications/runescape-launcher.desktop "$out/share/applications"
> +      cp -r ${runescape}/share/icons "$out/share/icons"
> +      substituteInPlace "$out/share/applications/runescape-launcher.desktop" \
> +        --replace "/usr/bin/runescape-launcher" "$out/bin/RuneScape"

```suggestion
        --replace "/usr/bin/runescape-launcher" "RuneScape"
```

Using a full path will confuse some desktop environments when a future update changes it.
