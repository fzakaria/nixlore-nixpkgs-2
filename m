From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce a type for options that contain the path to a secret file
Date: Tue, 07 Jun 2022 16:26:53 +0000
Message-ID: <174978.rc891455437@nixpkgs.nixlore.dev>
In-Reply-To: <174978.rc891009373@nixpkgs.nixlore.dev>
References: <174978@nixpkgs.nixlore.dev> <174978.rc891009373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174978#discussion_r891455437
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -395,6 +396,30 @@ rec {
> [...]
> +      type = mkOptionType {
> +        name = "secretFile";
> +        description = "quoted path to a secret file";
> +        # either the return value of makeWorldReadable or a proper string. We
> +        # deliberately refuse paths, because toString x and "${x}" behave
> +        # differently. Some modules might handle paths correctly, others will
> +        # not, and anyway users can either quote the path or use makeWorldReadable.
> +        check = x: ((isCoercibleToString x && (x.canBePublic or false)) || (isString x && !(hasPrefix "/nix/store" x))) && (hasPrefix "/" "${x}");

not quite: path copying is really lazy. paths shouldn't be copied to the store unless they are interpolated into strings, constructed through `builtins.path`, or copyingly coerced by plugins. (can be checked by taking a path to a large file and munging it a bit. only when it is coerced to string, eg by interpolation or taking substrings, does the copy happen)

this check looks safe as long as we can guarantee that no interpolations are evaluated before the check is, but that too might be hard to do with perfect accuracy
