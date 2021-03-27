From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nebula: add basic module
Date: Sat, 27 Mar 2021 17:39:16 +0000
Message-ID: <111518.rc602764905@nixpkgs.nixlore.dev>
In-Reply-To: <111518.patch.064e0af80b57@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev> <111518.patch.064e0af80b57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518#discussion_r602764905
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -0,0 +1,212 @@
> [...]
> +
> +  options = {
> +    services.nebula = {
> +      networks = mkOption {
> +        description = "Nebula network definitions.";
> +        default = {};
> +        type = types.attrsOf (types.submodule {
> +          options = {

One request - can you add an enable option to each Nebula network? Setting enable = false is more convenient to disable a Nebula network than commenting the whole submodule.

Edit: Maybe just default it to true too.
