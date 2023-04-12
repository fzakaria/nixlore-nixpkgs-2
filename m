From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Wed, 12 Apr 2023 19:32:29 +0000
Message-ID: <210423.rc1164558290@nixpkgs.nixlore.dev>
In-Reply-To: <210423.rc1164135395@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.rc1164135395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1164558290
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +174,104 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +      let
> +        path2Deconstructed = deconstructPath path2;
> +      in
> +        assert assertMsg
> +        (path1Deconstructed.root == path2Deconstructed.root) ''
> +          lib.path.hasPrefix: Filesystem roots must be the same for both paths, but paths with different roots were given:
> +              first argument: "${toString path1}" (root "${toString path1Deconstructed.root}")
> +              second argument: "${toString path2}" (root "${toString path2Deconstructed.root}")'';

Subscribed to that issue, though I don't want to get into that rabbit hole myself right now :)

I applied your other suggestion to remove the parenthesis from the error message though
