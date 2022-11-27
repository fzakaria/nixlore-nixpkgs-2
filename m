From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mari0: use copyDesktopItems
Date: Sun, 27 Nov 2022 23:14:04 +0000
Message-ID: <196969.rc1033027532@nixpkgs.nixlore.dev>
In-Reply-To: <196969.patch.b95d3db40c55@nixpkgs.nixlore.dev>
References: <196969@nixpkgs.nixlore.dev> <196969.patch.b95d3db40c55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196969#discussion_r1033027532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mari0/default.nix b/pkgs/games/mari0/default.nix
> @@ -1,41 +1,36 @@
> [...]
>      zip -9 -r ${pname}.love ./*
> -    mv ${pname}.love $out/share/games/lovegames/${pname}.love
> -    makeWrapper ${love_11}/bin/love $out/bin/${pname} --add-flags $out/share/games/lovegames/${pname}.love
> -    ln -s ${desktopItem}/share/applications/* $out/share/applications/
> -    chmod +x $out/bin/${pname}
> +    install -Dm444 -t $out/share/games/lovegames/ ${pname}.love
> +    makeWrapper ${love}/bin/love $out/bin/${pname} \
> +                --add-flags $out/share/games/lovegames/${pname}.love

```suggestion
      --add-flags $out/share/games/lovegames/${pname}.love
```
