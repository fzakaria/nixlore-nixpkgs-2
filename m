From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dotd: add option to emulate behavior of .d folders
Date: Fri, 28 Oct 2022 23:42:27 +0000
Message-ID: <198317.rc1008580273@nixpkgs.nixlore.dev>
In-Reply-To: <198317.patch.60c696e31b14@nixpkgs.nixlore.dev>
References: <198317@nixpkgs.nixlore.dev> <198317.patch.60c696e31b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198317#discussion_r1008580273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/dotd.nix b/nixos/modules/config/dotd.nix
> @@ -0,0 +1,59 @@
> [...]
> +in {
> +  options = {
> +    environment.dotd = mkOption {
> +      description = mdDoc "Module to create .d like directories and special files that when read get the contents of the files in the .d folder in sort order";
> +      default = {};
> +      type = types.attrsOf (types.submodule {
> +        options = {
> +          enable = mkEnableOption (mdDoc "Create this file, create it's .d folder and the required stuff to make the file get the contents from the files inside the .d folder");

This is missing an example
