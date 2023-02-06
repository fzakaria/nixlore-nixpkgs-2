From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovftool: 4.4.1-16812187 -> 4.5.0-20459872
Date: Mon, 06 Feb 2023 22:18:57 +0000
Message-ID: <214663.rc1097978778@nixpkgs.nixlore.dev>
In-Reply-To: <214663.patch.b11de88b221e@nixpkgs.nixlore.dev>
References: <214663@nixpkgs.nixlore.dev> <214663.patch.b11de88b221e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214663#discussion_r1097978778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -91,9 +43,9 @@ let
>    ovftoolSource = if builtins.hasAttr system ovftoolBundles then
>                      ovftoolBundles.${system}
>                    else
> -                    requireFile {
> +                    builtins.fetchurl {

```suggestion
                    fetchurl {
```
that could fix eval
