From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: add patch to enable building with linux kernel 5.11
Date: Wed, 07 Apr 2021 21:33:11 +0000
Message-ID: <118740.rc609083807@nixpkgs.nixlore.dev>
In-Reply-To: <118740.patch.8aa84bc5794a@nixpkgs.nixlore.dev>
References: <118740@nixpkgs.nixlore.dev> <118740.patch.8aa84bc5794a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118740#discussion_r609083807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/virtualbox/default.nix b/pkgs/os-specific/linux/virtualbox/default.nix
> @@ -1,6 +1,8 @@
> -{ stdenv, virtualbox, kernel }:
> +{ stdenv, virtualbox, kernel, lib }:
>  
> -stdenv.mkDerivation {
> +let inherit (lib) optional versionAtLeast;
> +
> +in stdenv.mkDerivation {
>    name = "virtualbox-modules-${virtualbox.version}-${kernel.version}";

```suggestion
stdenv.mkDerivation {
  name = "virtualbox-modules-${virtualbox.version}-${kernel.version}";
```
