From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Fri, 14 Apr 2023 17:31:06 +0000
Message-ID: <201027.rc1167114300@nixpkgs.nixlore.dev>
In-Reply-To: <201027.rc1167091143@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.rc1167091143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1167114300
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -2,27 +2,75 @@
> [...]
> +            in
> +            ''
> +              mkdir -p $out/${artifactDirectory}
> +                ${lndir}/bin/lndir -silent ${artifact} $out/${artifactDirectory}
> +            '';
> +        in
> +        ''
> +          ${

I think that would actually make it more complicated, because the flow would be less obvious.

Here, the highly hierarchical artifact attribute set is being traversed and reduced to `ln` commands.
The levels corresponding to OSes, architectures and build variants are each recursed over, with every step adding more to a `commands` list that bubbles up to the `concatStringsSep`.

The deepest `foldl'` is the most confusing: It starts with a `commands` list containing the base variant artifact commands, and then continues to recurse over the other build variant artifacts.
