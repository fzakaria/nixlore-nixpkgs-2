From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-tour: refactor, add desktop entry, 0.0.1 -> unstable-2022-01-03
Date: Tue, 15 Mar 2022 16:17:36 +0000
Message-ID: <163575.rc827166640@nixpkgs.nixlore.dev>
In-Reply-To: <163575.patch.1b9bb6909a44@nixpkgs.nixlore.dev>
References: <163575@nixpkgs.nixlore.dev> <163575.patch.1b9bb6909a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163575#discussion_r827166640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nix-tour/default.nix b/pkgs/applications/misc/nix-tour/default.nix
> @@ -1,34 +1,46 @@
> [...]
> -    echo "#!${runtimeShell}" > $out/bin/nix-tour
> -    echo "cd $out/share/" >> $out/bin/nix-tour
> -    echo "${electron}/bin/electron $out/share/electron-main.js" >> $out/bin/nix-tour
> -    chmod 0755 $out/bin/nix-tour
> +    install -d $out/bin $out/share/${pname}
> +    cp -R * $out/share/${pname}
> +
> +    makeWrapper ${electron}/bin/electron $out/bin/${pname} \

```suggestion
    install -d $out/bin $out/share/nix-tour
    cp -R * $out/share/nix-tour

    makeWrapper ${electron}/bin/electron $out/bin/nix-tour \
```
