From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Firefox nix addon support
Date: Sun, 28 Jun 2020 16:39:26 +0000
Message-ID: <91724.rc446671579@nixpkgs.nixlore.dev>
In-Reply-To: <91724.rc446660628@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev> <91724.rc446660628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724#discussion_r446671579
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

Hmm I get your point but there is one problem the extid of the addon has to change every time the hash changes if this is not done firefox does not update the addons in every profile, if we supply only the path then it is not possible to generate the extid because we don't have the checksum.
