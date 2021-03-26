From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/generators: add toDhall
Date: Fri, 26 Mar 2021 11:29:31 +0000
Message-ID: <117672.rc602207018@nixpkgs.nixlore.dev>
In-Reply-To: <117672.rc602206498@nixpkgs.nixlore.dev>
References: <117672@nixpkgs.nixlore.dev> <117672.rc602206498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117672#discussion_r602207018
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -307,4 +307,30 @@ rec {
>  ${expr "" v}
>  </plist>'';
> 
> +  /* Translate a simple Nix expression to Dhall notation.
> +   * Note that integers are translated to Integer and never
> +   * the Natural type.
> +  */
> +  toDhall = x:

The attrset can be empty, but I want all generators to have the same interface  `toX { options } value`
