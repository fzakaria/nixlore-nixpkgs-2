From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepgit: init at 4.3
Date: Mon, 26 Dec 2022 21:08:07 +0000
Message-ID: <207812.rc1057344984@nixpkgs.nixlore.dev>
In-Reply-To: <207812.patch.7724ff072135@nixpkgs.nixlore.dev>
References: <207812@nixpkgs.nixlore.dev> <207812.patch.7724ff072135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207812#discussion_r1057344984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/deepgit/default.nix b/pkgs/applications/version-management/deepgit/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -pv $out/{bin,share/icons/hicolor/scalable/apps/}
> +    cp -a lib license.html $out
> +    cp bin/${pname}.sh $out/bin/${pname}
> +
> +    cp -av ${makeDesktopItem rec {

Please use copyDesktopItems
