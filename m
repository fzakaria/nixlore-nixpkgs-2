From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Reorganize windowmaker dockapps
Date: Sat, 07 Nov 2020 03:24:10 +0000
Message-ID: <103050.rc519088758@nixpkgs.nixlore.dev>
In-Reply-To: <103050.patch.7a7b4b49d594@nixpkgs.nixlore.dev>
References: <103050@nixpkgs.nixlore.dev> <103050.patch.7a7b4b49d594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103050#discussion_r519088758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/windowmaker/dockapps/AlsaMixer-app.nix b/pkgs/applications/window-managers/windowmaker/dockapps/AlsaMixer-app.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  dontConfigure = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -d $out/bin
> +    install -t $out/bin AlsaMixer.app
> +    (cd $out/bin; ln -s AlsaMixer.app AlsaMixer)

```suggestion
    ln -s $out/bin/AlsaMixer.app $out/bin/AlsaMixer
```
