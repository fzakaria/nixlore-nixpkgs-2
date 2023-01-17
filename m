From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.path.subpath.join: init
Date: Tue, 17 Jan 2023 18:24:17 +0000
Message-ID: <209099.rc1072626392@nixpkgs.nixlore.dev>
In-Reply-To: <209099.rc1069193213@nixpkgs.nixlore.dev>
References: <209099@nixpkgs.nixlore.dev> <209099.rc1069193213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209099#discussion_r1072626392
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -137,6 +141,84 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +      (all (path: subpathInvalidReason path == null) paths)
> +      # Otherwise we take our time to gather more info for a better error message
> +      (let
> +        # Strictly go through each path, throwing on the first invalid one
> +        # Tracks the list index in the fold accumulator
> +        trigger = foldl' (i: path:
> +          if subpathInvalidReason path != null
> +          then throw "lib.path.subpath.join: Element at index ${toString i} is not a valid subpath string: ${subpathInvalidReason path}"

See https://github.com/NixOS/nixpkgs/pull/208887#discussion_r1069737602
