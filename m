From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: Reference packages directly in `allowUnfreePredicate`
Date: Wed, 17 May 2023 01:28:50 +0000
Message-ID: <232324.rc1195833489@nixpkgs.nixlore.dev>
In-Reply-To: <232324.patch.188fe34d4745@nixpkgs.nixlore.dev>
References: <232324@nixpkgs.nixlore.dev> <232324.patch.188fe34d4745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232324#discussion_r1195833489
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -144,9 +144,9 @@ let
>      ''
>  
>        Alternatively you can configure a predicate to allow specific packages:
> -        { nixpkgs.config.${predicateConfigAttr} = pkg: builtins.elem (lib.getName pkg) [
> +        { nixpkgs.config.${predicateConfigAttr} = pkg: builtins.elem (lib.getName pkg) (map lib.getName [
>              "${lib.getName attrs}"

I'm not sure how this should be changed to get the attribute path from nixpkgs rather than the package name, that is:

- if `attrs == pkgs.vscode-fhs` it should print `vscode-fhs`, and
- if `attrs == pkgs.python3Packages.tensorrt` it should print `python3Packages.tensorrt`.

Please let me know if you have any ideas.
