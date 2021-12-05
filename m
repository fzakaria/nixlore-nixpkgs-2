From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/*: add trivial defaultText to options where applicable
Date: Sun, 05 Dec 2021 23:22:16 +0000
Message-ID: <147441.rc762631719@nixpkgs.nixlore.dev>
In-Reply-To: <147441.patch.25124556397b@nixpkgs.nixlore.dev>
References: <147441@nixpkgs.nixlore.dev> <147441.patch.25124556397b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147441#discussion_r762631719
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
> @@ -37,7 +37,7 @@ in
>          type = listOfMaintainers;
>          internal = true;
>          default = [];
> -        example = [ lib.maintainers.all ];
> +        example = literalExpression ''[ lib.maintainers.all ]'';

`all` is a weird one. What about `octocat`? Not a real maintainer, but gets the point across with less confusion. Without potentially bothering a real person.

```suggestion
        example = literalExpression ''[ lib.maintainers.octocat ]'';
```
