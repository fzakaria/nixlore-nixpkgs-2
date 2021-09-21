From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/firejail: wrappedPackages
Date: Tue, 21 Sep 2021 18:16:46 +0000
Message-ID: <108204.rc713301385@nixpkgs.nixlore.dev>
In-Reply-To: <108204.patch.1ab35425ee60@nixpkgs.nixlore.dev>
References: <108204@nixpkgs.nixlore.dev> <108204.patch.1ab35425ee60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108204#discussion_r713301385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
> @@ -78,12 +98,28 @@ in {
> [...]
> +    };
>    };
> 
>    config = mkIf cfg.enable {
>      security.wrappers.firejail.source = "${lib.getBin pkgs.firejail}/bin/firejail";
> 
> -    environment.systemPackages = [ pkgs.firejail ] ++ [ wrappedBins ];
> +    environment.systemPackages = [ pkgs.firejail ] ++ [ wrappedBins ] ++ wrappedPkgs;

```suggestion
    environment.systemPackages = [ pkgs.firejail wrappedBins ] ++ wrappedPkgs;
```
