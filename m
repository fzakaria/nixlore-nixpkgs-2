From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 19:41:15 +0000
Message-ID: <205190.rc1046309021@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1044908573@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1044908573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046309021
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,174 @@
> [...]
> +  # Returns true if the value is a valid subpath string, otherwise throws an error
> +  validSubpathString = value: errorPrefix:
> +    if ! isString value then
> +      throw "${errorPrefix}: Not a string"
> +    else if value == "" then
> +      throw "${errorPrefix}: The string is empty"
> +    else if substring 0 1 value == "/" then
> +      throw "${errorPrefix}: The string is an absolute path because it starts with `/`"

I'm also applying this to error for `..`
