From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linuxBuilder: Allow specifying different guest architectures
Date: Sat, 07 Oct 2023 12:51:26 +0000
Message-ID: <258502.rc1349517387@nixpkgs.nixlore.dev>
In-Reply-To: <258502.patch.921c9b972518@nixpkgs.nixlore.dev>
References: <258502@nixpkgs.nixlore.dev> <258502.patch.921c9b972518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258502#discussion_r1349517387
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -223,24 +223,25 @@ impure-cmds // appleSourcePackages // chooseLibs // {
> [...]
>          configuration = {
>            imports = [
>              ../../nixos/modules/profiles/macos-builder.nix
>            ] ++ modules;
>  
> -          virtualisation.host = { inherit pkgs; };
> +          # Default to the same pkgs as the host system, but allow overriding.
> +          virtualisation.host.pkgs = lib.mkOverride 900 pkgs;

```suggestion
          virtualisation.host.pkgs = lib.mkOverride 900 pkgs;
          
          nixpkgs.hostPlatform = toGuest stdenv.hostPlatform.system;
```
