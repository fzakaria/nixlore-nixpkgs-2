From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: generate apple packages preparing for update macos sdk
Date: Sun, 17 Jan 2021 17:38:03 +0000
Message-ID: <108590.rc559213534@nixpkgs.nixlore.dev>
In-Reply-To: <108590.rc559204911@nixpkgs.nixlore.dev>
References: <108590@nixpkgs.nixlore.dev> <108590.rc559204911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108590#discussion_r559213534
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -1,11 +1,14 @@
> [...]
> +  developerToolsPackages = import ./developer-tools-11.3.1.nix { inherit applePackage; };
> +
>    # This attrset can in theory be computed automatically, but for that to work nicely we need
>    # import-from-derivation to work properly. Currently it's rather ugly when we try to bootstrap
>    # a stdenv out of something like this. With some care we can probably get rid of this, but for
>    # now it's staying here.
> -  versions = {
> +  sdkNames = {

`versions` may cause some confusion between packages version and sdk version. Below we are using `version = sdkNames.${sdkName}.${pname} or "";`, if changing to `versions.${sdkName}` would it be a little strange?
