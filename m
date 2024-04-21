From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koodo-reader: init at 1.6.6
Date: Sun, 21 Apr 2024 16:25:14 +0000
Message-ID: <259840.rc1573846954@nixpkgs.nixlore.dev>
In-Reply-To: <259840.patch.07fcd33b93d6@nixpkgs.nixlore.dev>
References: <259840@nixpkgs.nixlore.dev> <259840.patch.07fcd33b93d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259840#discussion_r1573846954
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koodo-reader/package.nix b/pkgs/by-name/ko/koodo-reader/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 assets/icons/256x256.png $out/share/icons/hicolor/256x256/apps/${pname}.png
> +    install -Dm644 ${./mime-types.xml} $out/share/mime/packages/${pname}.xml

is this file fetched from somewhere? please document if so or consider to `fetchurl` it
