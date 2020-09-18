From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sameboy: init at 0.13.6
Date: Fri, 18 Sep 2020 12:17:11 +0000
Message-ID: <98177.rc490908903@nixpkgs.nixlore.dev>
In-Reply-To: <98177.patch.27000908ee03@nixpkgs.nixlore.dev>
References: <98177@nixpkgs.nixlore.dev> <98177.patch.27000908ee03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98177#discussion_r490908903
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/sameboy/default.nix b/pkgs/misc/emulators/sameboy/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    sed 's/-Werror //g' -i Makefile
> +    sed 's@"libgtk-3.so"@"${gtk3}/lib/libgtk-3.so"@g' -i OpenDialog/gtk.c
> +  '';
> +
> +  installPhase = ''
> +    pushd build/bin/SDL
> +    install -Dm755 sameboy $out/bin/sameboy
> +    rm sameboy

There's no need to remove this manually, the build env gets garbage collected in its entirety when it's not required anymore.
