From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/options/showOption: fix quoting of attr-names that are not identifiers
Date: Thu, 06 Oct 2022 21:00:42 +0000
Message-ID: <194035.rc989478754@nixpkgs.nixlore.dev>
In-Reply-To: <194035.patch.6396482dde41@nixpkgs.nixlore.dev>
References: <194035@nixpkgs.nixlore.dev> <194035.patch.6396482dde41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194035#discussion_r989478754
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -323,7 +323,13 @@ rec {
>      escapeOptionPart = part:
>        let
>          escaped = lib.strings.escapeNixString part;
> -      in if escaped == "\"${part}\""
> +        isIdentifier = x: builtins.match "^[a-zA-z_][a-zA-Z0-9_'-]*$" x != null;
> +        specialIdentifiers = [

```suggestion
        # We assume that these are "special values" and not real configuration data.
        # If it is real configuration data, it is rendered incorrectly.
        specialIdentifiers = [
```
