From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Fri, 13 May 2022 07:28:36 +0000
Message-ID: <172736.rc872081211@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc872060272@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc872060272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r872081211
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -994,4 +996,177 @@ rec {
> [...]
> +        # https://github.com/NixOS/nix/blob/2.8.0/src/libexpr/eval.cc#L1981-L2036
> +        stringValue = value:
> +          # We can't just use `toString` on all derivation attributes because that
> +          # would not put path literals in the closure. So we explicitly copy
> +          # those into the store here
> +          if builtins.typeOf value == "path" then "${value}"
> +          else if builtins.typeOf value == "list" then toString (map stringValue value)
> +          else toString value;

It does smell.

The name should be as awful as the concept of automatic string coercions. Nah, but more seriously maybe reflect the "coerceMore = true" param a bit:

`moreToString`?

I can't get excited about this function, but I guess it needs to be done. I would be surprised if there isn't already another implementation somewhere. Probably a non-recursive one because the use case didn't need it. Probably many if you include all the degenerate ones.
