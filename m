From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynablaster-revenge: Init at unstable-2022-04-15
Date: Sun, 27 Mar 2022 14:40:29 +0000
Message-ID: <165781.rc835917439@nixpkgs.nixlore.dev>
In-Reply-To: <165781.patch.de807a6dc3d6@nixpkgs.nixlore.dev>
References: <165781@nixpkgs.nixlore.dev> <165781.patch.de807a6dc3d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165781#discussion_r835917439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dynablaster-revenge/default.nix b/pkgs/games/dynablaster-revenge/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp dynablaster $out/bin/dynablaster
> +    mkdir -p $out/share/dynablaster
> +    cp -R data $out/share/dynablaster/
> +    wrapProgram $out/bin/dynablaster --run "cd $out/share/dynablaster"

```suggestion
    wrapProgram $out/bin/dynablaster \
      --chdir $out/share/dynablaster
```
