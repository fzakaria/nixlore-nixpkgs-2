From: "Luz" <Luz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynablaster-revenge: Init at unstable-2022-04-15
Date: Sat, 16 Apr 2022 20:49:03 +0000
Message-ID: <165781.rc851669653@nixpkgs.nixlore.dev>
In-Reply-To: <165781.rc847182567@nixpkgs.nixlore.dev>
References: <165781@nixpkgs.nixlore.dev> <165781.rc847182567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165781#discussion_r851669653
X-GitHub-Login: Luz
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

@OPNA2608 Maybe you are motivated to have a look at this?
