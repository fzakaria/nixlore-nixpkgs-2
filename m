From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sun, 12 Sep 2021 18:51:42 +0000
Message-ID: <126289.rc706878156@nixpkgs.nixlore.dev>
In-Reply-To: <126289.rc649161068@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev> <126289.rc649161068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#discussion_r706878156
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -210,5 +247,33 @@ in
>              ln --symbolic $wrapperDir ${wrapperDir}
>            fi
>          '';
> +
> +    ###### wrappers consistency checks
> +    system.extraDependencies = lib.singleton (pkgs.runCommandNoCCLocal

apparently runCommandNoCCLocal does not exist anymore:
```
$  nix-instantiate nixos/tests/gnome.nix
error: attribute 'runCommandNoCCLocal' missing, at /home/symphorien/src/nixpkgs/nixos/modules/security/wrappers/default.nix:254:47
(use '--show-trace' to show detailed location information)
```
