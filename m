From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: init at 3.5.3.223
Date: Mon, 03 Oct 2022 12:28:06 +0000
Message-ID: <194081.rc985724960@nixpkgs.nixlore.dev>
In-Reply-To: <194081.patch.f99c27e65376@nixpkgs.nixlore.dev>
References: <194081@nixpkgs.nixlore.dev> <194081.patch.f99c27e65376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194081#discussion_r985724960
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/hmcl/default.nix b/pkgs/tools/games/minecraft/hmcl/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    mkdir -p $out/share/java/hmcl
> +    install -Dm644 $src $out/share/java/hmcl/hmcl.jar
> +    install -Dm644 $icon $out/share/icons/hicolor/48x48/apps/hmcl.png
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    makeWrapper ${jre}/bin/java $out/bin/hmcl \

Any reason this isn't done in `installPhase`? Seems to me like there's no need to separate it.
