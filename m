From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: support meta.broken as a string to explain why it's broken
Date: Sat, 22 May 2021 15:46:39 +0000
Message-ID: <109407.rc637418876@nixpkgs.nixlore.dev>
In-Reply-To: <109407.patch.7e88ece477a7@nixpkgs.nixlore.dev>
References: <109407@nixpkgs.nixlore.dev> <109407.patch.7e88ece477a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109407#discussion_r637418876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -53,7 +53,7 @@ let
>      hasLicense attrs &&
>      isUnfree (lib.lists.toList attrs.meta.license);
>  
> -  isMarkedBroken = attrs: attrs.meta.broken or false;
> +  isMarkedBroken = attrs: attrs.meta.broken or false != false;

```suggestion
  isMarkedBroken = attrs: attrs.meta.broken or true;
```
