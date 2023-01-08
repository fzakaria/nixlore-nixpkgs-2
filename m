From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.attrsets: Add genAttrs'
Date: Sun, 08 Jan 2023 21:15:02 +0000
Message-ID: <209376.rc1064203351@nixpkgs.nixlore.dev>
In-Reply-To: <209376.patch.195c0a418fbc@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev> <209376.patch.195c0a418fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376#discussion_r1064203351
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -534,23 +534,42 @@ rec {
> [...]
> +    f:
> +    # The list of strings to map
> +    list:
> +    listToAttrs (map (n: nameValuePair n (f n)) list);
> +
> +  # DEPRECATED
> +  genAttrs = lib.warn
> +    "lib.genAttrs is deprecated, use lib.mapListToAttrs instead" (flip mapListToAttrs);

This is an old, widespread function.
Deprecating `genAttrs` now would cause third-party library maintainers to migrate and therefore break with previous nixpkgs versions, among which is the 22.11 installer.
I doubt that it should be deprecated at all because it is widespread, and because having the values and the variable name close together is nice.
