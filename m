From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Sat, 03 Sep 2022 10:26:52 +0000
Message-ID: <189318.rc962134974@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc961793524@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc961793524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r962134974
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -275,16 +275,16 @@ rec {
> [...]
>    */
>    literalDocBook = text:
>      if ! isString text then throw "literalDocBook expects a string."
> -    else { _type = "literalDocBook"; inherit text; };
> +    else
> +      lib.warn
> +        "literalDocBook is deprecated, use literalMD instead"
> +        { _type = "literalDocBook"; inherit text; };

They can't switch because they need to keep using docbook until 22.05 is EOL.

Delaying the warnings until the moment they can switch solves the problem for them.

For reference, this problem was described in https://github.com/NixOS/nixpkgs/issues/157667.
Machinery to automate deprecations was added in https://github.com/NixOS/nixpkgs/pull/163451.
