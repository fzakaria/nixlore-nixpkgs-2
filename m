From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Wed, 15 Mar 2023 21:06:20 +0000
Message-ID: <210423.rc1137773322@nixpkgs.nixlore.dev>
In-Reply-To: <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1137773322
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +209,100 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +    removePrefix /foo /foo
> +    => "./."
> +    removePrefix /foo/bar /foo
> +    => <error>
> +    removePrefix /. /foo
> +    => "./foo"
> +  */
> +  removePrefix = withTwoDeconstructedPaths "lib.path.removePrefix" (prefix: deconPrefix: path: deconPath:

I now added a third function to this PR, `removePrefix` because it's very related to the other two and can share a lot of the code. Previously in https://github.com/NixOS/nixpkgs/pull/200718 I called it `relativeTo`
