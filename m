From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Mon, 07 Mar 2022 10:24:08 +0000
Message-ID: <156533.rc820567063@nixpkgs.nixlore.dev>
In-Reply-To: <156533.rc818934267@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.rc818934267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r820567063
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -474,26 +488,58 @@ rec {
> [...]
> +      optionTreeToOption = decl:
> +        if isOption decl.options
> +        then decl
> +        else decl // {
> +            options = mkOption {
> +              type = types.submoduleWith {
> +                modules = [ { options = decl.options; } ];
> +                shorthandOnlyDefinesConfig = null;

Added

```
                # `null` is not intended for use by modules. It is an internal
                # value that means "whatever the user has declared elsewhere".
                # This might become obsolete with https://github.com/NixOS/nixpkgs/issues/162398
```
