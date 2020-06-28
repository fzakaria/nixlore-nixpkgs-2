From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Firefox nix addon support
Date: Sun, 28 Jun 2020 16:42:19 +0000
Message-ID: <91724.rc446671893@nixpkgs.nixlore.dev>
In-Reply-To: <91724.rc446660628@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev> <91724.rc446660628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724#discussion_r446671893
X-GitHub-Login: Qubasa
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

> @rycee Already has build an abstraction for that in `NUR`: [buildFirefoxXpiAddon](https://github.com/nix-community/nur-combined/blob/2ae8d6629942a9bcd42780ca9a834c8758af32df/repos/rycee/pkgs/firefox-addons/default.nix#L5)
> It also has an mechanism for updating firefox addons.

Ahh cool but that needs some adjustments if you want it to work with every addon. If you look at my pull request in line 119,
I change two possible ids that have to be set, (one is the old way that is there for compatibility) in the manifest.json
