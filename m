From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 19:42:17 +0000
Message-ID: <205190.rc1046310630@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1044936046@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1044936046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046310630
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,174 @@
> [...]
> +    => <error>
> +
> +  Type:
> +    subpath.normalise :: String -> String
> +  */
> +  subpath.normalise = path:
> +  assert validSubpathString path "lib.path.subpath.normalise: Argument ${pretty path} is not a valid subpath string";
> +    let components = splitSubpath path "lib.path.subpath.normalise: Argument ${path} can't be normalised";

Ideally `builtins.addErrorContext` would be more useful.. But yes error traces in Nix are definitely in scope for a future improvement, I don't think this PR is the right place for it though
