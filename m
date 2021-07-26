From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecwolf: init at 1.3.3
Date: Mon, 26 Jul 2021 21:11:05 +0000
Message-ID: <131593.rc676947242@nixpkgs.nixlore.dev>
In-Reply-To: <131593.patch.de9913708c01@nixpkgs.nixlore.dev>
References: <131593@nixpkgs.nixlore.dev> <131593.patch.de9913708c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131593#discussion_r676947242
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ecwolf/default.nix b/pkgs/games/ecwolf/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  # Install the required PK3 file (in the required data directory) and the desktop item
> +  postInstall = ''
> +    mkdir -p $out/share/ecwolf
> +    cp ecwolf.pk3 $out/share/ecwolf
> +
> +    cp -rv ${desktopItem}/share $out
> +  '';
> +

```suggestion
  '';
  
  desktopItems = [ desktopItem ];

```
I think this also requires copyDesktopItems to be brought into scope
