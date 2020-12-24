From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: strip query from filename
Date: Thu, 24 Dec 2020 07:13:18 +0000
Message-ID: <107515.rc548424698@nixpkgs.nixlore.dev>
In-Reply-To: <107515.rc548365163@nixpkgs.nixlore.dev>
References: <107515@nixpkgs.nixlore.dev> <107515.rc548365163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107515#discussion_r548424698
X-GitHub-Login: holymonson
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

In some situations it will end up with a tailing slash, to handle that we may need a seperated function. However, I'm not sure if it is suitable to land in `lib`, or deserve a better name rather than `nameFromURLStripQuery `.
