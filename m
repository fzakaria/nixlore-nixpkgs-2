From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fahclient: 7.6.21 -> 8.1.18
Date: Wed, 02 Aug 2023 19:23:54 +0000
Message-ID: <246832.rc1282326543@nixpkgs.nixlore.dev>
In-Reply-To: <246832.patch.3ff313cda176@nixpkgs.nixlore.dev>
References: <246832@nixpkgs.nixlore.dev> <246832.patch.3ff313cda176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246832#discussion_r1282326543
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/foldingathome/client.nix b/pkgs/applications/science/misc/foldingathome/client.nix
> @@ -1,60 +1,66 @@
> [...]
>  
> -  runScript = "/bin/FAHClient";
> +    cp install/lin/fah-client.desktop $out/share/applications/
> +    cp -r images $out/share/feh-client/
>  
> -  extraInstallCommands = ''
> -    mv $out/bin/$name $out/bin/FAHClient
> +    sed -e "s|Icon=.*|Icon=$out/share/feh-client/images/fahlogo.png|g" -i $out/share/applications/fah-client.desktop

```suggestion
    sed -e "s|Icon=.*|Icon=$out/share/feh-client/images/fahlogo.png|g" -i $out/share/applications/fah-client.desktop
    
    runHook postInstall
```
