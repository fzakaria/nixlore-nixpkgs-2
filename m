From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Firejail module: exposed wrappedBins
Date: Tue, 21 Sep 2021 18:20:09 +0000
Message-ID: <129700.rc713304435@nixpkgs.nixlore.dev>
In-Reply-To: <129700.patch.68710f93a94d@nixpkgs.nixlore.dev>
References: <129700@nixpkgs.nixlore.dev> <129700.patch.68710f93a94d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129700#discussion_r713304435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
> @@ -78,11 +78,20 @@ in {
> [...]
>    };
>  
>    config = mkIf cfg.enable {
>      security.wrappers.firejail.source = "${lib.getBin pkgs.firejail}/bin/firejail";
>  
> +    programs.firejail.package = wrappedBins;
> +
>      environment.systemPackages = [ pkgs.firejail ] ++ [ wrappedBins ];

```suggestion
    environment.systemPackages = [ pkgs.firejail wrappedBins ];
```
