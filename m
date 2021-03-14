From: "alexherbo2" <alexherbo2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Sun, 14 Mar 2021 22:52:37 +0000
Message-ID: <115011.rc593974645@nixpkgs.nixlore.dev>
In-Reply-To: <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev> <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#discussion_r593974645
X-GitHub-Login: alexherbo2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune.cr/default.nix b/pkgs/applications/editors/kakoune.cr/default.nix
> @@ -25,11 +25,16 @@ crystal.buildCrystalPackage rec {
>    lockFile = ./shard.lock;
>  
>    installPhase = ''
> -    cp $out/share/kcr/commands/edit/kcr-edit-search $out/bin
> -    cp $out/share/kcr/commands/fzf/kcr-fzf-* $out/bin
> +    mkdir -p $out/bin
> +    cp bin/kcr $out/bin
> +    cp share/kcr/commands/edit/kcr-edit-search $out/bin

You can replace with `cp share/kcr/commands/*/kcr-* $out/bin`.
