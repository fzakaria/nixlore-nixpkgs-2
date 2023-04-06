From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats: consistent comment support
Date: Thu, 06 Apr 2023 14:57:41 +0000
Message-ID: <224456.rc1159920068@nixpkgs.nixlore.dev>
In-Reply-To: <224456.rc1159875031@nixpkgs.nixlore.dev>
References: <224456@nixpkgs.nixlore.dev> <224456.rc1159875031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224456#discussion_r1159920068
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -34,7 +39,7 @@ rec {
>    inherit (import ./formats/java-properties/default.nix { inherit lib pkgs; })
>      javaProperties;
>  
> -  json = {}: {
> +  json = { ... }: {

I thought it made sense as some of the formatters have `...` (ini, keyValue, gitIni), but not all (javaProperties, elixirconf, toml, yaml, json) so perhaps all of them should (for consistency).
It's so that they can be used generically, ignoring the arguments they don't support instead of erroring out. But I can not do this if it makes more sense.

EDIT: Yup, it's exactly as @Infinidoge said
