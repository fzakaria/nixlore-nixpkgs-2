From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authy: init at 1.8.3
Date: Wed, 17 Feb 2021 00:50:24 +0000
Message-ID: <113307.rc577243951@nixpkgs.nixlore.dev>
In-Reply-To: <113307.patch.8e372cdfab65@nixpkgs.nixlore.dev>
References: <113307@nixpkgs.nixlore.dev> <113307.patch.8e372cdfab65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113307#discussion_r577243951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/authy/default.nix b/pkgs/applications/misc/authy/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    mkdir -p "$out/share/applications/"
> +    cp "$out/meta/gui/authy.desktop" "$out/share/applications/"
> +
> +    mkdir -p "$out/share/pixmaps/apps"
> +    cp "$out/meta/gui/icon.png" "$out/share/pixmaps/authy.png"
> +
> +    mkdir -p "$out/bin"
> +    cp "$out/${pname}" "$out/bin/${pname}"

```suggestion
    # Desktop file
    mkdir -p $out/bin $out/share/applications/ $out/share/pixmaps/apps/
    cp $out/meta/gui/authy.desktop $out/share/applications/
    cp $out/meta/gui/icon.png $out/share/pixmaps/authy.png
    cp $out/${pname} $out/bin/${pname}
```
