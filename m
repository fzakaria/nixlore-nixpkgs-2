From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: strip query from filename
Date: Thu, 24 Dec 2020 03:23:41 +0000
Message-ID: <107515.rc548365163@nixpkgs.nixlore.dev>
In-Reply-To: <107515.patch.474dfb425953@nixpkgs.nixlore.dev>
References: <107515@nixpkgs.nixlore.dev> <107515.patch.474dfb425953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107515#discussion_r548365163
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -116,13 +116,15 @@ let
> [...]
>  in
>  
>  stdenvNoCC.mkDerivation {
>    name =
>      if showURLs then "urls"
>      else if name != "" then name
> -    else baseNameOf (toString (builtins.head urls_));
> +    else nameFromURLStripQuery (toString (builtins.head urls_));

```suggestion
    else lib.nameFromURL (toString (builtins.head urls_)) "?";
```
