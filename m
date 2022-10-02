From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: init at 3.5.3.223
Date: Sun, 02 Oct 2022 20:21:25 +0000
Message-ID: <194081.rc985291292@nixpkgs.nixlore.dev>
In-Reply-To: <194081.r1127688586@nixpkgs.nixlore.dev>
References: <194081@nixpkgs.nixlore.dev> <194081.r1127688586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194081#discussion_r985291292
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl/default.nix b/pkgs/games/hmcl/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  desktopItems = [ desktopItem ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/opt/hmcl
> +    install -Dm644 $hmcl $out/opt/hmcl/hmcl.jar
> +    install -Dm644 ${./icon.png} $out/share/icons/hicolor/48x48/apps/hmcl.png

I think its a bad idea to include the icon in nixpkgs, its relatively big. Can we fetch it instead?
