From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Fri, 02 Sep 2022 15:44:13 +0000
Message-ID: <189318.rc961811767@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc961793524@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc961793524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r961811767
X-GitHub-Login: pennae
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

wouldn't that only delay the annoyance to third-party modules by one release? if they want to not see warnings during the last release that supports both docbook and markdown they'll still have to write docs twice for that period or work with a common denominator. especially for modules that are rarely or never used with unstable, they'd see the same brick wall of deprecation notices, only later?

we honestly don't quite follow how moving the warnings into the future will make anything nicer for folks unless every module maintainer reads the complete release notes and acts upon them quickly (which seems rather unlikely)
