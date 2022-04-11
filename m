From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynablaster-revenge: Init at unstable-2022-04-15
Date: Mon, 11 Apr 2022 10:35:11 +0000
Message-ID: <165781.rc847182567@nixpkgs.nixlore.dev>
In-Reply-To: <165781.patch.de807a6dc3d6@nixpkgs.nixlore.dev>
References: <165781@nixpkgs.nixlore.dev> <165781.patch.de807a6dc3d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165781#discussion_r847182567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dynablaster-revenge/default.nix b/pkgs/games/dynablaster-revenge/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    runHook preInstall
> +
> +  '' + (if stdenv.isDarwin then ''
> +    mkdir -p $out/{Applications,bin}
> +    mv {,$out/Applications/}${meta.mainProgram}.app
> +    ln -s $out/{Applications/${meta.mainProgram}.app/Contents/MacOS,bin}/${meta.mainProgram}
> +  '' else ''
> +    install -Dm755 {,$out/bin/}${meta.mainProgram}

Please hardcode or use pname.
