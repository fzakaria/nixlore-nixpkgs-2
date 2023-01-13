From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Fri, 13 Jan 2023 11:56:07 +0000
Message-ID: <210423.rc1069327356@nixpkgs.nixlore.dev>
In-Reply-To: <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1069327356
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +95,114 @@ let
> [...]
> +      (isPath ancestor)
> +      "lib.path.isDescendantOf: First argument is of type ${typeOf ancestor}, but a path value was expected";
> +    assert assertMsg
> +      (isPath descendant)
> +      "lib.path.isDescendantOf: Second argument is of type ${typeOf ancestor}, but a path value was expected";
> +    assert assertMsg
> +      (ancestor'.root == descendant'.root)
> +      "lib.path.isDescendantOf: First argument \"${toString ancestor}\" (root ${toString ancestor'.root}) has a different filesystem root than the second argument \"${toString descendant}\" (root ${toString descendant'.root})";

See comment in the other PR.
