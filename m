From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Firefox nix addon support
Date: Sun, 28 Jun 2020 14:53:56 +0000
Message-ID: <91724.rc446660628@nixpkgs.nixlore.dev>
In-Reply-To: <91724.patch.9712bbdf7454@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev> <91724.patch.9712bbdf7454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724#discussion_r446660628
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -75,6 +83,88 @@ let
> [...]
> +        else if ! (builtins.hasAttr "url" a) || ! (builtins.isString a.url) then
> +          throw "Addon ${a.pname} needs an url"
> +        else if ! (builtins.hasAttr "sha256" a) || ! (builtins.isString a.sha256) then
> +          throw "Addon ${a.pname} needs an sha256 checksum"
> +        else stdenv.mkDerivation rec {
> +          pname = a.name;
> +          version = "1.0";
> +          src = fetchurl {

Instead of passing in data `name`, `url` and `sha256` I would just take a path and move the `fetchurl` outside of this. This makes it more flexible because one could also download xpi files and pass them diretory or use other ways of downloading the xpi.
Also I would externalize this builder into something like `buildFirefoxAddon` so that people can override build phases and apply patches.
