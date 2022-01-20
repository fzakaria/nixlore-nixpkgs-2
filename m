From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abricotine: init at 1.0.0
Date: Thu, 20 Jan 2022 19:05:39 +0000
Message-ID: <148175.rc789071117@nixpkgs.nixlore.dev>
In-Reply-To: <148175.patch.29da98e2061d@nixpkgs.nixlore.dev>
References: <148175@nixpkgs.nixlore.dev> <148175.patch.29da98e2061d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148175#discussion_r789071117
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/abricotine/default.nix b/pkgs/applications/editors/abricotine/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/opt/abricotine $out/share/pixmaps
> +    cp -r . $out/opt/abricotine
> +    # Icons dir does not follow typical structure
> +    cp $out/opt/abricotine/icons/abricotine.svg $out/share/pixmaps/
> +    cp ${exec_script} $out/opt/abricotine/exec_script
> +    chmod u+x $out/opt/abricotine/exec_script

Feels a bit crammed IMO:
```suggestion
    mkdir -p $out/opt/abricotine $out/share/pixmaps
    cp -r . $out/opt/abricotine
    
    # Icons dir does not follow typical structure
    cp $out/opt/abricotine/icons/abricotine.svg $out/share/pixmaps/
    
    cp ${exec_script} $out/opt/abricotine/exec_script
    chmod u+x $out/opt/abricotine/exec_script
```
