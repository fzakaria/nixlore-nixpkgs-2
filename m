From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Thu, 08 Dec 2022 00:30:06 +0000
Message-ID: <199363.rc1042808819@nixpkgs.nixlore.dev>
In-Reply-To: <199363.patch.e19a89921ef9@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.patch.e19a89921ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1042808819
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -294,7 +297,7 @@ rec {
>              introSpace = if multiline then "\n${indent}  " else " ";
>              outroSpace = if multiline then "\n${indent}" else " ";
>      in if   isInt      v then toString v
> -    else if isFloat    v then "~${toString v}"
> +    else if isFloat    v then toString v

still very much hate float formatting in nix, and have the feeling that `toJSON` would be better here (because it can display tiny values like `1.0e-10 / 3`  almost correctly)
